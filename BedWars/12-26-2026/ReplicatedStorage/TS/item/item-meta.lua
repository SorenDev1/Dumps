-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BreakBlockDamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BreakBlockDamageType
local BlockHealthType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "shared", "block", "block-meta").BlockHealthType
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, RandomUtil = out.ColorUtil, out.RandomUtil
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local ItemUpgradeTierAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").ItemUpgradeTierAttr
local BaconBladeBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "bacon-blade-balance").BaconBladeBalance
local BlackMarketeerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "black-marketeer-balance").BlackMarketeerBalance
local FrankensteinCurseBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frankenstein-curse-balance").FrankensteinCurseBalance
local FrostyBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-balance").FrostyBalance
local FrostyHammerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-hammer-balance").FrostyHammerBalance
local HotdogBatBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "hotdog-bat-balance").HotdogBatBalance
local ItemBalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "item-balance-file").ItemBalanceFile
local JuggernautUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "juggernaut-balance-file").JuggernautUtil
local MagicalGirlRapierBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "magical-girl-rapier-balance").MagicalGirlRapierBalance
local ScissorSwordBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "scissor-sword-balance").ScissorSwordBalance
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local TurretId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "turret", "turret-id").TurretId
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local CarrotCannonConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "carrot-cannon", "carrot-cannon-constants").CarrotCannonConstants
local CometVolleyConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "comet-volley", "comet-volley-constants").CometVolleyConstants
local CottonCandyBlockConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "cotton-candy-block", "cotton-candy-block-config").CottonCandyBlockConfig
local CottonCandyMachineConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "cotton-candy-machine", "cotton-candy-machine-config").CottonCandyMachineConfig
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "snowball-launcher", "snowball-launcher-util")
local SnowballLauncherMode, SnowballLauncherUtil = v1.SnowballLauncherMode, v1.SnowballLauncherUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local AgniKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "agni", "agni-util").AgniKitUtil
local YetiBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "yeti", "yeti-balance").YetiBalance
local BlockKickerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "block-kicker", "block-kicker-kit-balance").BlockKickerKitBalance
local LumenBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "lumen", "lumen-balance").LumenBalance
local NinjaKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "ninja", "ninja-kit-balance").NinjaKitBalance
local QueenBeeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "queen-bee", "queen-bee-util").QueenBeeUtil
local SantaUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "santa", "santa-util").SantaUtil
local SpiritCatcherBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-catcher", "spirit-catcher-balance").SpiritCatcherBalance
local SpiritGardenerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-gardener", "spirit-gardener-balance").SpiritGardenerKitBalance
local SpiritSummonerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "spirit-summoner-constants").SpiritSummonerBalance
local SpiritSummonerProjectile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "spirit-summoner-projectiles").SpiritSummonerProjectile
local SummonedSpiritType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "summoned-spirit-type").SummonedSpiritType
local TrapperTrapMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-constants").TrapperTrapMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local ItemCatalogCollection = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item-catalog", "item-catalog-collection").ItemCatalogCollection
local ForkTridentBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "fork-trident", "fork-trident-balance").ForkTridentBalance
local GiantNeedleBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "giant-needle", "giant-needle-balance").GiantNeedleBalance
local GompyConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "gompy", "gompy-constants").GompyConstants
local BlockFootstepSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "lucky-block-drop-enums")
local LuckyBlockCategory, LuckyBlockPolarity, LuckyBlockRarity = BlockFootstepSound.LuckyBlockCategory, BlockFootstepSound.LuckyBlockPolarity, BlockFootstepSound.LuckyBlockRarity
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "recipe", "recipe-meta")
local getRecipeMeta, recipes = v2.getRecipeMeta, v2.recipes

BlockFootstepSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "footstep-sounds").BlockFootstepSound

local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local BaseItems = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "base-items").BaseItems
local BaseWeaponBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "base-weapon", "base-weapon-balance").BaseWeaponBalance
local createAudioPlayers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "create-audio-players").createAudioPlayers
local SetupItemMetaBlockTextures = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta-block-textures").SetupItemMetaBlockTextures
local SetupItemMetaHitSounds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta-hit-sounds").SetupItemMetaHitSounds
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

local function createDaggerMeta(p1) -- line: 75
    -- upvalues: AnimationType (copy), BLOCK_SIZE (copy), GameSound (copy)
    local t1 = {}

    for v3, v4 in {
            sharingDisabled = true,
            displayName = p1.displayName,
            image = p1.image,
            sword = {
                attackSpeed = 0.25,
                ignoreDamageCooldown = true,
                respectAttackSpeedForEffects = true,
                applyCooldownOnMiss = true,
                damage = p1.damage,
                swingAnimations = {
                    AnimationType.DAGGER_SWING_1,
                    AnimationType.DAGGER_SWING_2
                },
                firstPersonSwingAnimations = {
                    AnimationType.DAGGER_SWING_FP,
                    AnimationType.DAGGER_SWING_2_FP
                },
                swingSounds = {
                    GameSound.DAGGER_SWING_1,
                    GameSound.DAGGER_SWING_2,
                    GameSound.DAGGER_SWING_3,
                    GameSound.DAGGER_SWING_4
                },
                attackRange = 3.5 * BLOCK_SIZE,
                knockbackMultiplier = {
                    horizontal = 0.5,
                    vertical = 0.5
                }
            },
            firstPerson = {
                scale = 0.8,
                verticalOffset = -1.2
            }
        } do
        t1[v3] = v4
    end

    for v5, v6 in p1 do
        t1[v5] = v6
    end

    return t1
end

local function createGreatHammerMeta(p2) -- line: 109
    -- upvalues: AnimationType (copy), BLOCK_SIZE (copy), GameSound (copy), BaseWeaponBalance (copy)
    local t2 = {}

    for v7, v8 in {
            sharingDisabled = true,
            displayName = p2.displayName,
            image = p2.image,
            sword = {
                respectAttackSpeedForEffects = true,
                applyCooldownOnMiss = true,
                multiHitCheckDurationSec = 0.25,
                damage = p2.damage,
                attackSpeed = BaseWeaponBalance.HAMMER_SWING_COOLDOWN,
                attackRange = 5 * BLOCK_SIZE,
                swingSounds = {
                    GameSound.JUGGERNAUT_ATTACK_SWING_1,
                    GameSound.JUGGERNAUT_ATTACK_SWING_2
                },
                swingAnimations = {
                    AnimationType.GREAT_HAMMER_SWING_1,
                    AnimationType.GREAT_HAMMER_SWING_2
                },
                firstPersonSwingAnimations = {
                    AnimationType.GREAT_HAMMER_SWING_1_FP,
                    AnimationType.GREAT_HAMMER_SWING_2_FP
                },
                knockbackMultiplier = {
                    horizontal = 1.2,
                    vertical = 1.1
                },
                chargedAttack = {
                    showHoldProgressAfterSec = 0.25,
                    attackCooldown = 0.65,
                    maxChargeTimeSec = BaseWeaponBalance.HAMMER_CHARGE_TIME,
                    minChargeTimeSec = BaseWeaponBalance.HAMMER_CHARGE_TIME,
                    bonusDamage = p2.damage * 0.35,
                    bonusKnockback = {
                        horizontal = 0.2,
                        vertical = 0.1
                    },
                    walkSpeedModifier = {
                        multiplier = 0.9
                    },
                    chargingEffects = {
                        thirdPersonAnim = AnimationType.GREAT_HAMMER_CHARGE,
                        firstPersonAnim = AnimationType.GREAT_HAMMER_CHARGE_FP,
                        sound = GameSound.FRYING_PAN_CHARGE
                    },
                    chargedSwingAnimations = { AnimationType.GREAT_HAMMER_CHARGED_SWING },
                    firstPersonChargedSwingAnimations = { AnimationType.GREAT_HAMMER_CHARGED_SWING_FP },
                    chargedSwingSounds = { GameSound.JUGGERNAUT_ATTACK_SWING_3 }
                }
            }
        } do
        t2[v7] = v8
    end

    for v9, v10 in p2 do
        t2[v9] = v10
    end

    return t2
end

local function createScytheMeta(p3) -- line: 161
    -- upvalues: AnimationType (copy)
    local t3 = {}

    for v11, v12 in {
            sharingDisabled = true,
            displayName = p3.displayName,
            image = p3.image,
            sword = {
                attackSpeed = 0.4,
                respectAttackSpeedForEffects = true,
                applyCooldownOnMiss = true,
                damage = p3.damage,
                swingAnimations = {},
                idleAnimation = AnimationType.SCYTHE_HOLD,
                chargedAttack = {
                    showHoldProgressAfterSec = 0.2,
                    maxChargeTimeSec = 2,
                    bonusDamage = 4,
                    disableOnGrounded = true,
                    bonusKnockback = {
                        horizontal = 0.5,
                        vertical = 0.5
                    }
                }
            },
            firstPerson = {
                scale = 0.8,
                verticalOffset = -1.2
            }
        } do
        t3[v11] = v12
    end

    for v13, v14 in p3 do
        t3[v13] = v14
    end

    return t3
end

local function createGauntletsMeta(p4) -- line: 198
    -- upvalues: AnimationType (copy)
    local t4 = {
        sharingDisabled = true,
        disableFirstPersonHoldAnimation = true,
        displayName = p4.displayName,
        image = p4.image,
        firstPerson = {
            scale = 1,
            verticalOffset = -1.2
        },
        sword = {
            attackSpeed = 0.21,
            ignoreDamageCooldown = true,
            damage = p4.damage,
            idleAnimation = AnimationType.GAUNTLETS_IDLE,
            chargedAttack = if p4.displayName == "Warfists" then {
                showHoldProgressAfterSec = 0.2,
                maxChargeTimeSec = 0.75,
                bonusKnockback = {
                    horizontal = 1,
                    vertical = 0.5
                },
                walkSpeedModifier = {
                    multiplier = 0.9
                }
            } else nil,
            swingSounds = {}
        }
    }
    local t6 = {}

    for v15, v16 in t4 do
        t6[v15] = v16
    end

    for v17, v18 in p4 do
        t6[v17] = v18
    end

    return t6
end

local t7 = {}

t7[ItemType.WOOD_SWORD] = {
    displayName = "Wood Sword",
    sharingDisabled = true,
    image = images.weapons.sword.big_wood_sword_image,
    sword = {
        damage = 20,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.SPIRIT_DAGGER] = {
    displayName = "Spirit Dagger",
    image = images.weapons.dagger.spirit_dagger_image,
    sword = {
        damage = 0,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN,
        swingAnimations = { AnimationType.PUNCH }
    }
}
t7[ItemType.SPIRIT_DAGGER_LEFT] = {
    displayName = "Spirit Dagger",
    image = images.weapons.sword.big_wood_sword_image,
    sword = {
        damage = 0,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN,
        swingAnimations = { AnimationType.PUNCH }
    }
}
t7[ItemType.PIRATE_SWORD_FP] = {
    displayName = "Pirate Sword",
    image = images.weapons.sword.pirate_sword_fp_image
}
t7[ItemType.CUTLASS_GHOST] = {
    displayName = "Ghost Cutlass",
    image = images.weapons.sword.cutlass_ghost_image,
    sword = {
        damage = 0,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    }
}
t7[ItemType.WOOD_GREAT_HAMMER] = createGreatHammerMeta({
    displayName = "Wood Great Hammer",
    description = "Deal large amounts of knockback to enemies.",
    damage = 23,
    image = images.weapons.great_hammer.great_hammer_image
})
t7[ItemType.STONE_GREAT_HAMMER] = createGreatHammerMeta({
    displayName = "Stone Great Hammer",
    description = "Deal large amounts of knockback to enemies. Downgrades to a Wood Great Hammer upon death.",
    damage = 29,
    image = images.weapons.great_hammer.stone_great_hammer_image,
    replaces = { ItemType.WOOD_GREAT_HAMMER }
})
t7[ItemType.IRON_GREAT_HAMMER] = createGreatHammerMeta({
    displayName = "Iron Great Hammer",
    description = "Deal large amounts of knockback to enemies. Downgrades to a Stone Great Hammer upon death.",
    damage = 35,
    image = images.weapons.great_hammer.iron_great_hammer_image,
    replaces = {
        ItemType.WOOD_GREAT_HAMMER,
        ItemType.STONE_GREAT_HAMMER
    }
})
t7[ItemType.DIAMOND_GREAT_HAMMER] = createGreatHammerMeta({
    displayName = "Diamond Great Hammer",
    description = "Deal large amounts of knockback to enemies. Downgrades to an Iron Great Hammer upon death.",
    damage = 48,
    image = images.weapons.great_hammer.diamond_great_hammer_image,
    replaces = {
        ItemType.WOOD_GREAT_HAMMER,
        ItemType.STONE_GREAT_HAMMER,
        ItemType.IRON_GREAT_HAMMER
    }
})
t7[ItemType.MYTHIC_GREAT_HAMMER] = createGreatHammerMeta({
    displayName = "Paragon",
    damage = 67,
    description = "Charge your hammer to activate an aura of healing for your teammates. Bonus healing on a successful charged attack. Downgrades to a Diamond Great Hammer upon death.",
    image = images.weapons.great_hammer.mythic_great_hammer_image,
    replaces = {
        ItemType.WOOD_GREAT_HAMMER,
        ItemType.STONE_GREAT_HAMMER,
        ItemType.IRON_GREAT_HAMMER,
        ItemType.DIAMOND_GREAT_HAMMER
    },
    itemCatalog = {
        collection = ItemCatalogCollection.MYTHIC_WEAPON
    }
})
t7[ItemType.FISHERMAN_GREAT_HAMMER] = createGreatHammerMeta({
    displayName = "Sunken Paragon",
    damage = 54,
    description = "Great Hammer.",
    sharingDisabled = true,
    image = images.weapons.great_hammer.mythic_great_hammer_image,
    replaces = {
        ItemType.WOOD_GREAT_HAMMER,
        ItemType.STONE_GREAT_HAMMER,
        ItemType.IRON_GREAT_HAMMER,
        ItemType.DIAMOND_GREAT_HAMMER
    }
})
t7[ItemType.STONE_SWORD] = {
    displayName = "Stone Sword",
    description = "Doesn't downgrade",
    sharingDisabled = true,
    image = images.weapons.sword.stone_sword_image,
    sword = {
        damage = 25,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.IRON_SWORD] = {
    displayName = "Iron Sword",
    description = "Doesn't downgrade",
    sharingDisabled = true,
    image = images.weapons.sword.iron_sword_image,
    sword = {
        damage = 30,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.DIAMOND_SWORD] = {
    displayName = "Diamond Sword",
    description = "Downgrades to an Iron Sword upon death.",
    sharingDisabled = true,
    image = images.weapons.sword.diamond_sword_image,
    sword = {
        damage = 42,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.ICE_SWORD] = {
    displayName = "Ice Sword",
    sharingDisabled = true,
    image = images.kits.ice_queen.ice_sword_image,
    sword = {
        damage = 44,
        attackSpeed = 0.3
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.EMERALD_SWORD] = {
    displayName = "Emerald Sword",
    description = "Downgrades to a Diamond Sword upon death.",
    sharingDisabled = true,
    image = images.weapons.sword.emerald_sword_image,
    sword = {
        damage = 55,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    itemCatalog = {
        collection = ItemCatalogCollection.MYTHIC_WEAPON
    }
}
t7[ItemType.VOID_SWORD] = {
    displayName = "Void Sword",
    sword = {
        damage = 42,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    image = images.weapons.glitch.glitch_void_sword_image
}
t7[ItemType.RAGEBLADE] = {
    displayName = "Rageblade",
    sharingDisabled = true,
    image = images.game_modes.juggernaut.juggernaut_rage_blade_image,
    sword = {
        damage = 70,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN * 0.8
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.DOUBLE_EDGE_SWORD] = {
    displayName = "Double Edge Sword",
    description = "Heal yourself by hitting or eliminating other players while taking damage over time.",
    image = images.weapons.sword.double_edge_sword_image,
    sword = {
        damage = 35,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.WOOD_DAO] = {
    displayName = "Wood Dao",
    description = "Charge to dash forward.",
    sharingDisabled = true,
    image = images.kits.dasher.wood_dao_image,
    sword = {
        damage = 20,
        daoDash = true,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    daoSword = {
        dashDamage = 16.5,
        armorMultiplier = 0.8
    }
}
t7[ItemType.STONE_DAO] = {
    displayName = "Stone Dao",
    description = "Charge to dash forward.",
    sharingDisabled = true,
    image = images.kits.dasher.stone_dao_image,
    sword = {
        damage = 25,
        daoDash = true,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    daoSword = {
        dashDamage = 19.8,
        armorMultiplier = 0.8
    }
}
t7[ItemType.IRON_DAO] = {
    displayName = "Iron Dao",
    description = "Charge to dash forward.",
    sharingDisabled = true,
    image = images.kits.dasher.iron_dao_image,
    sword = {
        damage = 30,
        daoDash = true,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    daoSword = {
        dashDamage = 23.1,
        armorMultiplier = 0.8
    }
}
t7[ItemType.DIAMOND_DAO] = {
    displayName = "Diamond Dao",
    description = "Charge to dash forward. Downgrades to an Iron Dao upon death.",
    sharingDisabled = true,
    image = images.kits.dasher.diamond_dao_image,
    sword = {
        damage = 42,
        daoDash = true,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    daoSword = {
        dashDamage = 27.500000000000004,
        armorMultiplier = 0.75
    }
}
t7[ItemType.EMERALD_DAO] = {
    displayName = "Emerald Dao",
    description = "Charge to dash forward. Downgrades to a Diamond Dao upon death.",
    sharingDisabled = true,
    image = images.kits.dasher.emerald_dao_image,
    sword = {
        damage = 55,
        daoDash = true,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    daoSword = {
        dashDamage = 30.800000000000004,
        armorMultiplier = 0.7
    }
}
t7[ItemType.SHEARS] = {
    displayName = "Shears",
    sharingDisabled = true,
    image = images.items.tools.shears_image,
    breakBlock = {
        [BreakBlockDamageType.WOOL] = 5
    }
}
t7[ItemType.WOOL_SHEAR] = {
    displayName = "Shears",
    sharingDisabled = true,
    image = images.items.tools.shears_image,
    breakBlock = {
        [BreakBlockDamageType.WOOL] = 5
    }
}
t7[ItemType.WOOD_PICKAXE] = {
    displayName = "Wood Pickaxe",
    sharingDisabled = true,
    image = images.items.pickaxe.wood_pickaxe_image,
    breakBlock = {
        [BreakBlockDamageType.STONE] = 5
    },
    firstPerson = {
        verticalOffset = -0.8
    }
}
t7[ItemType.STONE_PICKAXE] = {
    displayName = "Stone Pickaxe",
    sharingDisabled = true,
    image = images.items.pickaxe.stone_pickaxe_image,
    breakBlock = {
        [BreakBlockDamageType.STONE] = 8
    },
    firstPerson = {
        verticalOffset = -0.8
    }
}
t7[ItemType.IRON_PICKAXE] = {
    displayName = "Iron Pickaxe",
    sharingDisabled = true,
    image = images.items.tools.cake_breakspeed_image,
    breakBlock = {
        [BreakBlockDamageType.STONE] = 13
    },
    firstPerson = {
        verticalOffset = -0.8
    }
}
t7[ItemType.DIAMOND_PICKAXE] = {
    displayName = "Diamond Pickaxe",
    sharingDisabled = true,
    image = images.items.pickaxe.diamond_pickaxe_image,
    breakBlock = {
        [BreakBlockDamageType.STONE] = 20
    },
    firstPerson = {
        verticalOffset = -0.8
    }
}
t7[ItemType.PIRATE_SHOVEL] = {
    displayName = "Pirate Shovel",
    description = "Dig enemy blocks for treasure",
    image = images.items.pirate.pirate_shovel_image,
    breakBlock = {
        [BreakBlockDamageType.STONE] = 20
    },
    firstPerson = {
        verticalOffset = -0.8
    }
}
t7[ItemType.LASER_PICKAXE] = {
    displayName = "Laser Pickaxe",
    description = "Break blocks from afar with this powerful laserbeam!",
    breakBlockCooldown = 0.15,
    sharingDisabled = true,
    disableFirstPersonWalkAnimation = true,
    image = images.weapons.laser_pickaxe.laser_pickaxe_image,
    breakBlock = {
        [BreakBlockDamageType.STONE] = 22
    },
    breakBlockRange = 4 * BLOCK_SIZE,
    breakBlockSwingAnimationOverride = AnimationType.FLAMETHROWER_USE,
    firstPerson = {
        verticalOffset = 0.4,
        scale = 0.75,
        holdAnimation = AnimationType.FLAMETHROWER_IDLE
    }
}
t7[ItemType.DEFENSE_SCANNER] = {
    displayName = "Defense Scanner",
    sharingDisabled = true,
    keepOnDeath = true,
    image = images.kits.defender.defense_scanner_image,
    placesBlock = {
        blockType = ItemType.DEFENSE_SCANNER_BLOCK_SNAPPING
    }
}
t7[ItemType.DEFENSE_SCANNER_BLOCK_SNAPPING] = {
    displayName = "Defense Scanner Block Snapper",
    sharingDisabled = true,
    removeFromCustoms = true,
    block = {
        breakType = BreakBlockDamageType.STONE
    }
}
t7[ItemType.WOOD_AXE] = {
    displayName = "Wood Axe",
    sharingDisabled = true,
    image = images.items.axe.wood_axe_image,
    breakBlock = {
        [BreakBlockDamageType.WOOD] = 4
    },
    firstPerson = {
        verticalOffset = -0.8
    }
}
t7[ItemType.STONE_AXE] = {
    displayName = "Stone Axe",
    sharingDisabled = true,
    image = images.items.axe.stone_axe_image,
    breakBlock = {
        [BreakBlockDamageType.WOOD] = 8
    },
    firstPerson = {
        verticalOffset = -0.8
    }
}
t7[ItemType.IRON_AXE] = {
    displayName = "Iron Axe",
    sharingDisabled = true,
    image = images.items.axe.iron_axe_image,
    breakBlock = {
        [BreakBlockDamageType.WOOD] = 12
    },
    firstPerson = {
        verticalOffset = -0.8
    }
}
t7[ItemType.DIAMOND_AXE] = {
    displayName = "Diamond Axe",
    sharingDisabled = true,
    image = images.items.axe.diamond_axe_image,
    breakBlock = {
        [BreakBlockDamageType.WOOD] = 18
    },
    firstPerson = {
        verticalOffset = -0.8
    }
}

local PINATA = ItemType.WOOD_BOW
local t8 = {
    displayName = "Bow",
    sharingDisabled = true
}

t8.projectileSource = {
    fireDelaySec = 0.6,
    maxStrengthChargeSec = 0.65,
    minStrengthScalar = 0.3333333333333333,
    walkSpeedMultiplier = 0.35,
    multiShotChargeTime = 0.85,
    projectileType = function(p5) -- projectileType | line: 683
        -- upvalues: ItemType (copy)
        if p5 == ItemType.FIREWORK_ARROW then
            return "firework_arrow"
        end

        if p5 == ItemType.VOLLEY_ARROW then
            return "volley_arrow"
        end

        if p5 == ItemType.IRON_ARROW then
            return "iron_arrow"
        end

        if p5 == ItemType.ARROW then
        end

        return "arrow"
    end,
    ammoItemTypes = {
        ItemType.FIREWORK_ARROW,
        ItemType.ARROW,
        ItemType.VOLLEY_ARROW,
        ItemType.IRON_ARROW
    },
    launchSound = { GameSound.NEW_BOW_FIRE },
    chargeBeginSound = { GameSound.BOW_DRAW },
    thirdPerson = {
        aimAnimation = AnimationType.BOW_AIM,
        fireAnimation = AnimationType.BOW_FIRE,
        drawAnimation = AnimationType.BOW_DRAW
    }
}
t8.firstPerson = {
    verticalOffset = 0
}
t8.image = images.weapons.bow.feather_bow_image
t7[PINATA] = t8
PINATA = ItemType.WOOD_CROSSBOW
t8 = {
    displayName = "Crossbow",
    sharingDisabled = true
}

local t9 = {
    walkSpeedMultiplier = 0.35,
    multiShotChargeTime = 1.6
}

function t9.projectileType(p6) -- line: 723
    -- upvalues: ItemType (copy)
    if p6 == ItemType.FIREWORK_ARROW then
        return "crossbow_firework_arrow"
    end

    if p6 == ItemType.VOLLEY_ARROW then
        return "volley_arrow"
    end

    if p6 == ItemType.IRON_ARROW then
        return "crossbow_arrow_iron"
    end

    if p6 == ItemType.ARROW then
    end

    return "crossbow_arrow"
end

t9.ammoItemTypes = {
    ItemType.FIREWORK_ARROW,
    ItemType.ARROW,
    ItemType.IRON_ARROW
}
t9.fireDelaySec = BaseWeaponBalance.CROSSBOW_FIRE_DELAY
t9.launchSound = { GameSound.NEW_BOW_FIRE }
t9.reload = {
    reloadSound = { GameSound.CROSSBOW_RELOAD }
}
t9.firstPerson = {
    aimAnimation = AnimationType.FP_CROSSBOW_AIM,
    fireAnimation = AnimationType.FP_CROSSBOW_FIRE
}
t9.thirdPerson = {
    aimAnimation = AnimationType.CROSSBOW_AIM,
    fireAnimation = AnimationType.CROSSBOW_FIRE
}
t8.projectileSource = t9
t8.replaces = { ItemType.WOOD_BOW }
t8.image = images.weapons.bow.og_wood_crossbow_image
t7[PINATA] = t8
PINATA = ItemType.TACTICAL_CROSSBOW
t8 = {
    displayName = "Tactical Crossbow",
    sharingDisabled = true
}
t9 = {
    walkSpeedMultiplier = 0.35,
    multiShotChargeTime = 1.6
}

function t9.projectileType(p7) -- line: 765
    -- upvalues: ItemType (copy)
    if p7 == ItemType.FIREWORK_ARROW then
        return "tactical_crossbow_firework_arrow"
    end

    if p7 == ItemType.VOLLEY_ARROW then
        return "volley_arrow"
    end

    if p7 == ItemType.IRON_ARROW then
        return "tactical_crossbow_arrow_iron"
    end

    if p7 == ItemType.ARROW then
    end

    return "tactical_crossbow_arrow"
end

t9.ammoItemTypes = {
    ItemType.FIREWORK_ARROW,
    ItemType.ARROW,
    ItemType.IRON_ARROW
}
t9.fireDelaySec = BaseWeaponBalance.CROSSBOW_FIRE_DELAY
t9.launchSound = { GameSound.NEW_BOW_FIRE }
t9.reload = {
    reloadSound = { GameSound.CROSSBOW_RELOAD }
}
t9.firstPerson = {
    aimAnimation = AnimationType.FP_CROSSBOW_AIM,
    fireAnimation = AnimationType.FP_CROSSBOW_FIRE
}
t9.thirdPerson = {
    aimAnimation = AnimationType.CROSSBOW_AIM,
    fireAnimation = AnimationType.CROSSBOW_FIRE
}
t8.projectileSource = t9
t8.image = images.kits.archer.glitch_tactical_crossbow_image
t7[PINATA] = t8
PINATA = ItemType.TACTICAL_HEADHUNTER
t8 = {
    displayName = "Tactical Headhunter",
    description = "A tactical adaptation of the legendary Headhunter, this weapon deals massive damage!",
    sharingDisabled = true
}
t9 = {
    walkSpeedMultiplier = 0.35,
    multiShotChargeTime = 2
}

function t9.projectileType(p8) -- line: 805
    -- upvalues: ItemType (copy)
    if p8 == ItemType.FIREWORK_ARROW then
        return "headhunter_firework_arrow"
    end

    if p8 == ItemType.IRON_ARROW then
        return "tactical_headhunter_arrow_iron"
    end

    if p8 == ItemType.ARROW then
    end

    return "tactical_headhunter_arrow"
end

t9.ammoItemTypes = {
    ItemType.FIREWORK_ARROW,
    ItemType.ARROW,
    ItemType.IRON_ARROW
}
t9.fireDelaySec = BaseWeaponBalance.HEADHUNTER_FIRE_DELAY
t9.launchSound = {
    GameSound.HEADHUNTER_SHOOT_1,
    GameSound.HEADHUNTER_SHOOT_2,
    GameSound.HEADHUNTER_SHOOT_3,
    GameSound.HEADHUNTER_SHOOT_4
}
t9.reload = {
    reloadSound = { GameSound.CROSSBOW_RELOAD }
}
t9.firstPerson = {
    aimAnimation = AnimationType.HEADHUNTER_AIM_FP,
    fireAnimation = AnimationType.HEADHUNTER_SHOOT_FP
}
t9.thirdPerson = {
    aimAnimation = AnimationType.HEADHUNTER_AIM,
    fireAnimation = AnimationType.HEADHUNTER_SHOOT
}
t8.projectileSource = t9
t8.image = images.kits.archer.tactical_headhunter_image
t7[PINATA] = t8
t7[ItemType.FEATHER_BOW] = {
    displayName = "Feather Bow",
    projectileSource = {
        fireDelaySec = 1,
        maxStrengthChargeSec = 0.9,
        minStrengthScalar = 0.25,
        walkSpeedMultiplier = 0.25,
        projectileType = function() -- projectileType | line: 842
            return "arrow"
        end,
        ammoItemTypes = { ItemType.ARROW },
        launchSound = { GameSound.NEW_BOW_FIRE },
        chargeBeginSound = { GameSound.BOW_DRAW }
    },
    image = images.weapons.bow.feather_bow_image
}
PINATA = ItemType.FALCONER_BOW
t8 = {
    displayName = "Feather-light Bow",
    description = "Blessed by the wind, this lightweight weapon enables skilled archers to hunt their prey with speed and accuracy",
    sharingDisabled = true
}
t9 = {
    fireDelaySec = 0.6,
    maxStrengthChargeSec = 0.65,
    minStrengthScalar = 0.3333333333333333,
    multiShotChargeTime = 1
}

function t9.projectileType(p9) -- line: 859
    -- upvalues: ItemType (copy)
    if p9 == ItemType.FIREWORK_ARROW then
        return "firework_arrow"
    end

    if p9 == ItemType.VOLLEY_ARROW then
        return "volley_arrow"
    end

    if p9 == ItemType.IRON_ARROW then
        return "iron_arrow"
    end

    if p9 == ItemType.ARROW then
    end

    return "arrow"
end

t9.ammoItemTypes = {
    ItemType.FIREWORK_ARROW,
    ItemType.ARROW,
    ItemType.VOLLEY_ARROW,
    ItemType.IRON_ARROW
}
t9.launchSound = { GameSound.NEW_BOW_FIRE }
t9.chargeBeginSound = { GameSound.BOW_DRAW }
t9.thirdPerson = {
    aimAnimation = AnimationType.BOW_AIM,
    fireAnimation = AnimationType.BOW_FIRE,
    drawAnimation = AnimationType.BOW_DRAW
}
t8.projectileSource = t9
t8.firstPerson = {
    verticalOffset = 0
}
t8.image = BedwarsImageId.FALCONER_BOW
t8.replaces = { ItemType.WOOD_BOW }
t7[PINATA] = t8
PINATA = ItemType.FALCONER_CROSSBOW
t8 = {
    displayName = "Feather-light Crossbow",
    description = "Blessed by the wind, this lightweight weapon enables skilled archers to hunt their prey with speed and accuracy",
    sharingDisabled = true
}
t9 = {
    multiShotChargeTime = 1.6
}

function t9.projectileType(p10) -- line: 900
    -- upvalues: ItemType (copy)
    if p10 == ItemType.FIREWORK_ARROW then
        return "crossbow_firework_arrow"
    end

    if p10 == ItemType.VOLLEY_ARROW then
        return "volley_arrow"
    end

    if p10 == ItemType.IRON_ARROW then
        return "crossbow_arrow_iron"
    end

    if p10 == ItemType.ARROW then
    end

    return "crossbow_arrow"
end

t9.ammoItemTypes = {
    ItemType.FIREWORK_ARROW,
    ItemType.ARROW,
    ItemType.IRON_ARROW
}
t9.fireDelaySec = BaseWeaponBalance.CROSSBOW_FIRE_DELAY
t9.launchSound = { GameSound.NEW_BOW_FIRE }
t9.reload = {
    reloadSound = { GameSound.CROSSBOW_RELOAD }
}
t9.firstPerson = {
    aimAnimation = AnimationType.FP_CROSSBOW_AIM,
    fireAnimation = AnimationType.FP_CROSSBOW_FIRE
}
t9.thirdPerson = {
    aimAnimation = AnimationType.CROSSBOW_AIM,
    fireAnimation = AnimationType.CROSSBOW_FIRE
}
t8.projectileSource = t9
t8.image = BedwarsImageId.FALCONER_CROSSBOW
t8.replaces = {
    ItemType.FALCONER_BOW,
    ItemType.WOOD_BOW,
    ItemType.WOOD_CROSSBOW
}
t8.firstPerson = {
    scale = 0.9,
    verticalOffset = -0.25
}
t7[PINATA] = t8
PINATA = ItemType.FALCONER_HEADHUNTER
t8 = {
    displayName = "Feather-light Headhunter",
    description = "Blessed by the wind, this lightweight weapon enables skilled archers to hunt their prey with speed and accuracy. Hit headshots for massive damage!",
    sharingDisabled = true
}
t9 = {
    multiShotChargeTime = 2
}

function t9.projectileType(p11) -- line: 945
    -- upvalues: ItemType (copy)
    if p11 == ItemType.FIREWORK_ARROW then
        return "headhunter_firework_arrow"
    end

    if p11 == ItemType.IRON_ARROW then
        return "headhunter_arrow_iron"
    end

    if p11 == ItemType.ARROW then
    end

    return "headhunter_arrow"
end

t9.ammoItemTypes = {
    ItemType.FIREWORK_ARROW,
    ItemType.ARROW,
    ItemType.IRON_ARROW
}
t9.fireDelaySec = BaseWeaponBalance.HEADHUNTER_FIRE_DELAY
t9.launchSound = {
    GameSound.HEADHUNTER_SHOOT_1,
    GameSound.HEADHUNTER_SHOOT_2,
    GameSound.HEADHUNTER_SHOOT_3,
    GameSound.HEADHUNTER_SHOOT_4
}
t9.reload = {
    reloadSound = { GameSound.CROSSBOW_RELOAD }
}
t9.firstPerson = {
    aimAnimation = AnimationType.HEADHUNTER_AIM_FP,
    fireAnimation = AnimationType.HEADHUNTER_SHOOT_FP
}
t9.thirdPerson = {
    aimAnimation = AnimationType.HEADHUNTER_AIM,
    fireAnimation = AnimationType.HEADHUNTER_SHOOT
}
t8.projectileSource = t9
t8.image = BedwarsImageId.FALCONER_HEADHUNTER
t8.replaces = {
    ItemType.FALCONER_CROSSBOW,
    ItemType.WOOD_CROSSBOW,
    ItemType.FALCONER_BOW,
    ItemType.WOOD_BOW
}
t7[PINATA] = t8
t7[ItemType.TELEPEARL] = {
    displayName = "Telepearl",
    description = "A magical teleportation orb that can be thrown.",
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 983
            return "telepearl"
        end,
        ammoItemTypes = { ItemType.TELEPEARL },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    },
    image = images.weapons.telepearl.telepearl_image
}
t7[ItemType.ARROW] = {
    displayName = "Arrow",
    hotbarFillRight = true,
    image = images.weapons.arrow.arrow_image
}
t7[ItemType.IRON_ARROW] = {
    displayName = "Iron Arrow",
    hotbarFillRight = true,
    sharingDisabled = true,
    description = "Increased projectile damage",
    image = images.weapons.arrow.iron_arrow_image
}
t7[ItemType.FIREWORK_ARROW] = {
    displayName = "Firework Arrow",
    hotbarFillRight = true,
    image = images.items.fireworks.firework_arrow_image
}
t7[ItemType.FIREBALL] = {
    displayName = "Fireball",
    description = "Throw fireball that explodes on impact.",
    sharingDisabled = true,
    projectileSource = {
        fireDelaySec = 1,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 1018
            return "fireball"
        end,
        ammoItemTypes = { ItemType.FIREBALL },
        launchSound = { GameSound.FIREBALL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        },
        thirdPerson = {
            fireAnimation = AnimationType.PUNCH
        }
    },
    image = images.weapons.fireball.fireball_image
}
PINATA = ItemType.DIRT
t8 = {
    displayName = "Dirt",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT
}

function t9.createPlaceAudioPlayers() -- line: 1041
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 3
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GRASS
t8 = {
    displayName = "Grass",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT
}

function t9.createPlaceAudioPlayers() -- line: 1057
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 2
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.STONE] = {
    displayName = "Stone",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        health = 50,
        blastResistance = 2,
        regenSpeed = 0.1,
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 1,
                blockData = 0
            },
            {
                blockId = 152,
                mapBlockOverride = {
                    filterType = "Include",
                    mapNames = { "mw_Mines" },
                    config = {
                        breakable = true
                    }
                }
            }
        }
    }
}
t7[ItemType.STONE_TILES] = {
    displayName = "Stone Tiles",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 201
            }
        }
    }
}
t7[ItemType.COBBLESTONE] = {
    displayName = "Cobblestone",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 4
            }
        }
    }
}
PINATA = ItemType.MOSS_BLOCK
t8 = {
    displayName = "Moss Block",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT
}

function t9.createPlaceAudioPlayers() -- line: 1125
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {},
    materialColor = {
        Color3.fromRGB(60, 229, 0),
        ColorUtil.hexColor(2154445),
        ColorUtil.hexColor(3264140),
        ColorUtil.hexColor(3721138),
        Color3.fromRGB(0, 232, 118)
    }
}
t9.minecraftConversions = {
    {
        blockId = 48
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.STONE_PILLAR] = {
    displayName = "Stone Pillar",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 202
            }
        }
    }
}
t7[ItemType.STONE_SLAB] = {
    displayName = "Stone Slab",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 43,
                blockData = 8
            },
            {
                blockId = 43,
                blockData = 0
            },
            {
                blockId = 44,
                blockData = 0
            }
        }
    }
}
t7[ItemType.STONE_BRICK] = {
    displayName = "Stone Brick",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        blastResistance = 2,
        health = 75,
        regenSpeed = 0.1,
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 98
            }
        }
    }
}
t7[ItemType.STONE_BRICK_BUILDER] = {
    displayName = "Stone Wall Builder",
    description = "Build a stone wall",
    image = images.items.stone_brick_builder_image,
    footstepSound = BlockFootstepSound.STONE,
    block = {
        blastResistance = 1.73,
        health = 75,
        breakType = BreakBlockDamageType.STONE
    }
}
PINATA = ItemType.BRICK
t8 = {
    displayName = "Brick",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createPlaceAudioPlayers() -- line: 1205
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 45
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.ANDESITE
t8 = {
    displayName = "ANDESITE",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createPlaceAudioPlayers() -- line: 1221
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 1,
        blockData = 5
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.ANDESITE_POLISHED
t8 = {
    displayName = "Polished Andesite",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createPlaceAudioPlayers() -- line: 1238
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 1,
        blockData = 6
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.DIORITE
t8 = {
    displayName = "Diorite",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createPlaceAudioPlayers() -- line: 1255
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 1,
        blockData = 3
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.DIORITE_POLISHED
t8 = {
    displayName = "Polished Diorite",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createPlaceAudioPlayers() -- line: 1272
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 1,
        blockData = 4
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GRANITE
t8 = {
    displayName = "Granite",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createPlaceAudioPlayers() -- line: 1289
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 1,
        blockData = 1
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GRANITE_POLISHED
t8 = {
    displayName = "Polished Granite",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createPlaceAudioPlayers() -- line: 1306
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 1,
        blockData = 2
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.OBSIDIAN] = {
    displayName = "Obsidian",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        health = 150,
        blastResistance = 10,
        regenSpeed = 0.2,
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 49
            }
        }
    }
}
t7[ItemType.FISHERMAN_CORAL] = {
    displayName = "Coral",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        health = 210,
        blastResistance = 5,
        regenSpeed = 0.2,
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 8012
            }
        }
    }
}
t7[ItemType.WOOD_PLANK_OAK] = {
    displayName = "Oak Plank",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastResistance = 1.4,
        health = 35,
        flammable = true,
        flameSpreadStopChance = 0.4,
        regenSpeed = 0.15,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 5
            }
        }
    }
}
t7[ItemType.WOOD_PLANK_OAK_BUILDER] = {
    displayName = "Oak Plank Wall",
    description = "Build a wood wall",
    image = images.items.wood_plank_oak_builder_image,
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastResistance = 1.4,
        health = 30,
        breakType = BreakBlockDamageType.WOOD
    }
}
t7[ItemType.DRAWBRIDGE] = {
    displayName = "Bridge Printer",
    description = "Hit with your hammer to toggle a scaffold bridge!",
    sharingDisabled = true,
    footstepSound = BlockFootstepSound.STONE,
    block = {
        blastResistance = 1.4,
        health = 10,
        disableInventoryPickup = true,
        maxPlaced = 24,
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {},
            rotation = {}
        }
    },
    drawBridgeSource = {}
}
t7[ItemType.SCAFFOLD] = {
    displayName = "Scaffold",
    sharingDisabled = true,
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastResistance = 1.4,
        health = 1,
        disableInventoryPickup = true,
        flammable = true,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {},
            rotation = {}
        },
        collectionServiceTags = { "scaffold" }
    }
}
t7[ItemType.OAK_LOG] = {
    displayName = "Oak Log",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 30,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 17
            },
            {
                blockId = 35
            },
            {
                blockId = 159,
                blockData = 8
            }
        }
    }
}
t7[ItemType.BIRCH_LOG] = {
    displayName = "Birch Log",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 30,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 17,
                blockData = 2
            }
        }
    }
}
t7[ItemType.SPRUCE_LOG] = {
    displayName = "Spruce Log",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 30,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 17,
                blockData = 1
            }
        }
    }
}
t7[ItemType.HICKORY_LOG] = {
    displayName = "Hickory Log",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 30,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 17,
                blockData = 3
            }
        }
    }
}
t7[ItemType.MAPLE_LOG] = {
    displayName = "Maple Log",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 30,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 162,
                blockData = 0
            }
        }
    }
}
t7[ItemType.FIR_LOG] = {
    displayName = "Fir Log",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 30,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 162,
                blockData = 1
            }
        }
    }
}
t7[ItemType.WOOD_PLANK_BIRCH] = {
    displayName = "Birch Wood Plank",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 30,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 5,
                blockData = 2
            }
        }
    }
}
t7[ItemType.WOOD_PLANK_SPRUCE] = {
    displayName = "Spruce Wood Plank",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 30,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 5,
                blockData = 1
            }
        }
    }
}
t7[ItemType.WOOD_PLANK_HICKORY] = {
    displayName = "Hickory Wood Plank",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 30,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 5,
                blockData = 3
            }
        }
    }
}
t7[ItemType.WOOD_PLANK_MAPLE] = {
    displayName = "Maple Wood Plank",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 30,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 5,
                blockData = 4
            }
        }
    }
}
t7[ItemType.WOOD_PLANK_FIR] = {
    displayName = "Fir Wood Plank",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 30,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 5,
                blockData = 5
            }
        }
    }
}
t7[ItemType.BOOKSHELF] = {
    displayName = "Bookshelf",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 15,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 47
            }
        }
    }
}
t7[ItemType.GLASS] = {
    displayName = "Glass",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        health = 1,
        seeThrough = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 20
            },
            {
                blockId = 95,
                blockData = 0
            },
            {
                blockId = 95,
                blockData = 1
            },
            {
                blockId = 95,
                blockData = 2
            },
            {
                blockId = 95,
                blockData = 3
            },
            {
                blockId = 95,
                blockData = 4
            },
            {
                blockId = 95,
                blockData = 5
            },
            {
                blockId = 95,
                blockData = 6
            },
            {
                blockId = 95,
                blockData = 7
            },
            {
                blockId = 95,
                blockData = 8
            },
            {
                blockId = 95,
                blockData = 9
            },
            {
                blockId = 95,
                blockData = 10
            },
            {
                blockId = 95,
                blockData = 11
            },
            {
                blockId = 95,
                blockData = 12
            },
            {
                blockId = 95,
                blockData = 13
            },
            {
                blockId = 95,
                blockData = 14
            },
            {
                blockId = 95,
                blockData = 15
            }
        }
    },
    image = images.items.glass_image
}
t7[ItemType.BED] = {
    displayName = "Bed",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastProof = true,
        blastResistance = 1E+07,
        seeThrough = true,
        disableInventoryPickup = true,
        health = 24,
        noRegen = true,
        healthType = BlockHealthType.GLOBAL,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "bed" },
        minecraftConversions = {
            {
                blockId = 12005
            }
        }
    }
}
t7[ItemType.OG_BED] = {
    displayName = "Bed",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastProof = true,
        blastResistance = 1E+07,
        seeThrough = true,
        disableInventoryPickup = true,
        health = 24,
        noRegen = true,
        healthType = BlockHealthType.GLOBAL,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "bed" }
    }
}
t7[ItemType.INFLATABLE_BED] = {
    displayName = "Inflatable Bed",
    footstepSound = BlockFootstepSound.GUM,
    block = {
        blastProof = true,
        blastResistance = 1E+07,
        seeThrough = true,
        disableInventoryPickup = true,
        health = 24,
        noRegen = true,
        healthType = BlockHealthType.GLOBAL,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "InflatableBed" },
        minecraftConversions = {
            {
                blockId = 12005
            }
        }
    }
}
t7[ItemType.FLAG] = {
    displayName = "Flag",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastProof = true,
        seeThrough = true,
        disableInventoryPickup = true,
        health = 18,
        denyPlaceOn = true,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "flag" },
        minecraftConversions = {
            {
                blockId = 12006
            }
        }
    }
}
PINATA = ItemType.PINATA
t8 = {
    displayName = "Piñata",
    sharingDisabled = true,
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    maxPlaced = 1,
    disableInventoryPickup = true,
    health = 35,
    seeThrough = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 1727
    -- upvalues: RandomUtil (copy), GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(RandomUtil.fromList(GameSound.PINATA_HIT_1, GameSound.PINATA_HIT_2, GameSound.PINATA_HIT_3))
end

function t9.createHitAudioPlayers() -- line: 1730
    -- upvalues: RandomUtil (copy), GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(RandomUtil.fromList(GameSound.PINATA_HIT_1, GameSound.PINATA_HIT_2, GameSound.PINATA_HIT_3))
end

t9.collectionServiceTags = { "piggy-bank" }
t9.minecraftConversions = {
    {
        blockId = 8013
    }
}
t8.block = t9
t8.image = images.kits.pinata.pinata_item_render
t7[PINATA] = t8
t7[ItemType.LEATHER_HELMET] = {
    displayName = "Leather Helmet",
    sharingDisabled = true,
    armor = {
        damageReductionMultiplier = 0.12,
        slot = ArmorSlot.HELMET
    },
    image = images.items.armor.leather_helmet_image
}
t7[ItemType.LEATHER_CHESTPLATE] = {
    displayName = "Leather Chestplate",
    sharingDisabled = true,
    armor = {
        damageReductionMultiplier = 0.16,
        slot = ArmorSlot.CHESTPLATE
    },
    image = images.items.armor.leather_chestplate_image
}
t7[ItemType.LEATHER_BOOTS] = {
    displayName = "Leather Boots",
    sharingDisabled = true,
    armor = {
        damageReductionMultiplier = 0.08,
        slot = ArmorSlot.BOOTS
    },
    image = images.items.armor.leather_boots_image
}
t7[ItemType.IRON_HELMET] = {
    displayName = "Iron Helmet",
    sharingDisabled = true,
    armor = {
        damageReductionMultiplier = 0.2,
        slot = ArmorSlot.HELMET
    },
    image = images.items.helmet.iron_helmet_image
}
t7[ItemType.IRON_CHESTPLATE] = {
    displayName = "Iron Chestplate",
    sharingDisabled = true,
    armor = {
        damageReductionMultiplier = 0.24,
        slot = ArmorSlot.CHESTPLATE
    },
    image = images.items.chestplate.iron_chestplate_image
}
t7[ItemType.IRON_BOOTS] = {
    displayName = "Iron Boots",
    sharingDisabled = true,
    armor = {
        damageReductionMultiplier = 0.12,
        slot = ArmorSlot.BOOTS
    },
    image = images.kits.block_kicker.block_kicker_boot_image
}
t7[ItemType.DIAMOND_HELMET] = {
    displayName = "Diamond Helmet",
    sharingDisabled = true,
    armor = {
        damageReductionMultiplier = 0.24,
        slot = ArmorSlot.HELMET
    },
    image = images.items.helmet.diamond_helmet_image
}
t7[ItemType.DIAMOND_CHESTPLATE] = {
    displayName = "Diamond Chestplate",
    sharingDisabled = true,
    image = images.items.chestplate.diamond_chestplate_image,
    armor = {
        damageReductionMultiplier = 0.32,
        slot = ArmorSlot.CHESTPLATE
    }
}
t7[ItemType.DIAMOND_BOOTS] = {
    displayName = "Diamond Boots",
    sharingDisabled = true,
    armor = {
        damageReductionMultiplier = 0.2,
        slot = ArmorSlot.BOOTS
    },
    image = images.items.boots.diamond_boots_image
}
t7[ItemType.EMERALD_HELMET] = {
    displayName = "Emerald Helmet",
    sharingDisabled = true,
    armor = {
        damageReductionMultiplier = 0.24,
        slot = ArmorSlot.HELMET
    },
    image = images.items.helmet.emerald_helmet_image
}
t7[ItemType.EMERALD_CHESTPLATE] = {
    displayName = "Emerald Chestplate",
    sharingDisabled = true,
    image = images.items.chestplate.emerald_chestplate_image,
    armor = {
        damageReductionMultiplier = 0.4,
        slot = ArmorSlot.CHESTPLATE
    }
}
t7[ItemType.EMERALD_BOOTS] = {
    displayName = "Emerald Boots",
    sharingDisabled = true,
    armor = {
        damageReductionMultiplier = 0.2,
        slot = ArmorSlot.BOOTS
    },
    image = images.items.boots.emerald_boots_image
}
t7[ItemType.VOID_HELMET] = {
    displayName = "Void Helmet",
    armor = {
        damageReductionMultiplier = 0.2,
        slot = ArmorSlot.HELMET
    },
    image = images.items.helmet.void_helmet_image
}
t7[ItemType.VOID_CHESTPLATE] = {
    displayName = "Void Chestplate",
    armor = {
        damageReductionMultiplier = 0.34,
        slot = ArmorSlot.CHESTPLATE
    },
    image = images.items.chestplate.shield_active_image
}
t7[ItemType.VOID_BOOTS] = {
    displayName = "Void Boots",
    armor = {
        damageReductionMultiplier = 0.16,
        slot = ArmorSlot.BOOTS
    },
    image = images.items.boots.void_boots_image
}
t7[ItemType.JUGGERNAUT_HELMET] = {
    displayName = "Juggernaut Helmet",
    armor = {
        damageReductionMultiplier = 0.26,
        slot = ArmorSlot.HELMET
    },
    image = images.game_modes.juggernaut.juggernaut_helmet_image
}
t7[ItemType.JUGGERNAUT_CHESTPLATE] = {
    displayName = "Juggernaut Chestplate",
    image = images.game_modes.juggernaut.juggernaut_armor_render,
    armor = {
        damageReductionMultiplier = 0.42,
        slot = ArmorSlot.CHESTPLATE
    }
}
t7[ItemType.JUGGERNAUT_BOOTS] = {
    displayName = "Juggernaut Boots",
    armor = {
        damageReductionMultiplier = 0.22,
        slot = ArmorSlot.BOOTS
    },
    image = images.game_modes.juggernaut.juggernaut_boots_image
}
t7[ItemType.IRON] = {
    displayName = "Iron",
    hotbarFillRight = true,
    displayNameColor = Color3.fromRGB(255, 255, 255),
    image = images.items.resources.iron_image
}
t7[ItemType.DIAMOND] = {
    displayName = "Diamond",
    hotbarFillRight = true,
    displayNameColor = ColorUtil.hexColor(5636095),
    image = images.items.resources.diamond,
    pickUpOverlaySound = GameSound.NEW_DIAMOND_PICKUP
}
t7[ItemType.EMERALD] = {
    displayName = "Emerald",
    hotbarFillRight = true,
    displayNameColor = ColorUtil.hexColor(5635925),
    image = images.items.resources.emerald_image,
    pickUpOverlaySound = GameSound.NEW_EMERALD_PICKUP
}
t7[ItemType.GOLD] = {
    displayName = "Gold",
    hotbarFillRight = true,
    displayNameColor = Color3.fromRGB(255, 209, 0),
    image = images.items.resources.gold_image
}
t7[ItemType.CANDY] = {
    displayName = "Candy",
    hotbarFillRight = true,
    sharingDisabled = true,
    displayNameColor = ColorUtil.hexColor(5635925),
    image = images.kits.pinata.candy_image
}
t7[ItemType.VOID_CRYSTAL] = {
    displayName = "Void Crystal",
    hotbarFillRight = true,
    displayNameColor = Theme.mcPink,
    image = images.items.resources.crystal_ore_image
}
PINATA = ItemType.EMERALD_BLOCK
t8 = {
    displayName = "Emerald Block",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    blastResistance = 0.25,
    health = 100,
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 1950
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 133
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GALACTITE
t8 = {
    displayName = "Galactite",
    footstepSound = BlockFootstepSound.VOID
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 1966
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 87
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GALACTITE_BRICK
t8 = {
    displayName = "Galactite Brick",
    footstepSound = BlockFootstepSound.VOID
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 1982
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 112
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.KOBBLAK
t8 = {
    displayName = "Kobblak",
    footstepSound = BlockFootstepSound.VOID
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 1998
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 216
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.VOID_DIRT
t8 = {
    displayName = "Void Dirt",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2014
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GRASS_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 3,
        blockData = 1
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.VOID_GROWTH
t8 = {
    displayName = "Void Growth",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2031
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GRASS_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 214
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.VOID_GRASS
t8 = {
    displayName = "Kresh",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2047
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GRASS_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 3,
        blockData = 2
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SPIRIT_GRASS
t8 = {
    displayName = "Spirit Grass",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2064
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GRASS_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 110
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SPIRIT_FOLIAGE
t8 = {
    displayName = "Spirit Foliage",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2080
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GRASS_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 251,
        blockData = 3
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CHERRY_FOLIAGE
t8 = {
    displayName = "Cherry Foliage",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2097
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GRASS_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 251,
        blockData = 6
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.RUBY_LEAVES
t8 = {
    displayName = "Ruby Leaves",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2114
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GRASS_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 21
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.AMBER_LEAVES
t8 = {
    displayName = "Amber Leaves",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2130
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GRASS_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 16
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.WILTED_FOLIAGE
t8 = {
    displayName = "Wilted Foliage",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2146
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GRASS_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 153
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.FROZEN_FOLIAGE
t8 = {
    displayName = "Frozen Foliage",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2162
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GRASS_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 56
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.DIAMOND_BLOCK
t8 = {
    displayName = "Diamond Block",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    blastResistance = 0.25,
    health = 100,
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2180
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 57
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.IRON_BLOCK
t8 = {
    displayName = "Iron Block",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    blastResistance = 0.25,
    health = 100,
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2198
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 42
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GOLD_BLOCK
t8 = {
    displayName = "Gold Block",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2214
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 251,
        blockData = 4
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GUILDED_IRON
t8 = {
    displayName = "Guilded Iron Block",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2231
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 41
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.COPPER_BLOCK
t8 = {
    displayName = "Copper Block",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2247
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 14
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.STEEL_BLOCK
t8 = {
    displayName = "Steel Block",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 2263
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 15
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.WOOL_WHITE] = BaseItems.wool({
    displayName = "White Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 0
        }
    }
})
PINATA = ItemType.WOOL_BUILDER
t8 = {
    displayName = "Wool Wall",
    description = "Build a wool wall",
    removeFromCustoms = true,
    image = images.items.wool_builder_image,
    footstepSound = BlockFootstepSound.WOOL
}
t9 = {
    health = 8,
    blastResistance = 0.65,
    wool = true,
    flammable = true,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 2285
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.WOOL_BREAK)
end

function t9.createPlaceAudioPlayers() -- line: 2288
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t8.block = t9
t7[PINATA] = t8
t7[ItemType.WOOL_BLUE] = BaseItems.wool({
    displayName = "Blue Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 11
        },
        {
            blockId = 35,
            blockData = 3
        }
    }
})
t7[ItemType.WOOL_RED] = BaseItems.wool({
    displayName = "Red Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 14
        }
    }
})
t7[ItemType.WOOL_GREEN] = BaseItems.wool({
    displayName = "Green Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 5
        },
        {
            blockId = 35,
            blockData = 13
        }
    }
})
t7[ItemType.WOOL_ORANGE] = BaseItems.wool({
    displayName = "Orange Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 1
        }
    }
})
t7[ItemType.WOOL_YELLOW] = BaseItems.wool({
    displayName = "Yellow Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 4
        }
    }
})
t7[ItemType.WOOL_PINK] = BaseItems.wool({
    displayName = "Pink Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 6
        }
    }
})
t7[ItemType.WOOL_CYAN] = BaseItems.wool({
    displayName = "Cyan Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 9
        }
    }
})
t7[ItemType.WOOL_PURPLE] = BaseItems.wool({
    displayName = "Purple Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 10
        }
    }
})
t7[ItemType.WOOL_BROWN] = BaseItems.wool({
    displayName = "Brown Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 12
        }
    }
})
t7[ItemType.WOOL_BLACK] = BaseItems.wool({
    displayName = "Black Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 15
        }
    }
})
t7[ItemType.WOOL_GRAY] = BaseItems.wool({
    displayName = "Gray Wool",
    minecraftConversions = {
        {
            blockId = 35,
            blockData = 7
        }
    }
})
PINATA = ItemType.VOLATILE_STONE
t8 = {
    displayName = "Volatile Stone",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    greedyMesh = {
        emissiveTextureBrightness = 2,
        textures = {}
    },
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 2390
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.pointLight = {
    Brightness = 0.5,
    Shadows = true,
    Range = 12,
    Color = Color3.fromRGB(176, 250, 191)
}
t9.minecraftConversions = {
    {
        blockId = 12020
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.VOID_BLOCK
t8 = {
    displayName = "Void Rock",
    footstepSound = BlockFootstepSound.VOID
}
t9 = {
    greedyMesh = {
        textures = {}
    },
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 2412
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "void_block" }
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.INVISIBLE_BLOCK
t8 = {
    displayName = "Void Rock",
    removeFromCustoms = true,
    footstepSound = BlockFootstepSound.VOID
}
t9 = {
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 2423
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.FLYING_MONSTER_BLOCK
t8 = {
    displayName = "Air",
    removeFromCustoms = true
}
t9 = {
    disableInventoryPickup = true,
    denyPlaceOn = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 2434
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "no-query-block" }
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.DAMAGE_BANNER
t8 = {
    displayName = "Fire Banner",
    description = "Place banner that grants 'Fire II' to yourself and any team member inside banner radius.",
    sharingDisabled = true,
    image = images.kits.vesta.damage_banner_image,
    maxStackSize = {
        amount = 3
    }
}
t9 = {
    health = 80,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    seeThrough = true,
    maxPlaced = 1,
    denyPlaceOn = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2453
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

function t9.createHitAudioPlayers() -- line: 2456
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "flag-kit" }
t9.minecraftConversions = {
    {
        blockId = 12007
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.DEFENSE_BANNER
t8 = {
    displayName = "Defense Banner",
    description = "Place banner that grants 'Anti Knockback' to yourself and any team member inside banner radius.",
    sharingDisabled = true,
    image = images.kits.vesta.defense_banner_image,
    maxStackSize = {
        amount = 3
    }
}
t9 = {
    health = 80,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    seeThrough = true,
    maxPlaced = 1,
    denyPlaceOn = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2481
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

function t9.createHitAudioPlayers() -- line: 2484
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "flag-kit" }
t9.minecraftConversions = {
    {
        blockId = 12008
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.HEAL_BANNER
t8 = {
    displayName = "Heal Banner",
    description = "Place banner that heals yourself and any team member inside banner radius.",
    sharingDisabled = true,
    image = images.kits.vesta.heal_banner_image,
    maxStackSize = {
        amount = 3
    }
}
t9 = {
    health = 80,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    seeThrough = true,
    maxPlaced = 1,
    denyPlaceOn = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2509
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

function t9.createHitAudioPlayers() -- line: 2512
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "flag-kit" }
t9.minecraftConversions = {
    {
        blockId = 12009
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.PIRATE_FLAG
t8 = {
    displayName = "Pirate Flag",
    description = "Periodically collects nearby dropped items",
    image = images.items.pirate.pirate_flag_image
}
t9 = {
    health = 40,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    seeThrough = true,
    maxPlaced = 1,
    denyPlaceOn = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2533
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

function t9.createHitAudioPlayers() -- line: 2536
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "pirate-flag" }
t9.minecraftConversions = {
    {
        blockId = 12022
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.IRON_ORE_MESH_BLOCK
t8 = {
    displayName = "Iron Ore",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 100,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    noRegen = true,
    seeThrough = true,
    blastResistance = 0.25,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2556
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

function t9.createHitAudioPlayers() -- line: 2559
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.minecraftConversions = {
    {
        blockId = 12021
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.PIRATE_TELESCOPE] = {
    displayName = "Pirate Telescope",
    description = "Grants nearby allies enhanced projectiles",
    image = images.items.pirate.pirate_telescope_image
}
PINATA = ItemType.CLAY
t8 = {
    displayName = "Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2583
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 82
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_ORANGE
t8 = {
    displayName = "Orange Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2600
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 1
    },
    {
        blockId = 251,
        blockData = 1
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_DARK_GREEN
t8 = {
    displayName = "Dark Green Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2621
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 13
    },
    {
        blockId = 18,
        blockData = 1
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_LIGHT_GREEN
t8 = {
    displayName = "Light Green Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2642
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 5
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_RED
t8 = {
    displayName = "Red Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2660
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 14
    },
    {
        blockId = 251,
        blockData = 14
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_PINK
t8 = {
    displayName = "Pink Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2681
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 6
    },
    {
        blockId = 159,
        blockData = 2
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_BLUE
t8 = {
    displayName = "Blue Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2702
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 251,
        blockData = 11
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_PURPLE
t8 = {
    displayName = "Purple Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2720
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 10
    },
    {
        blockId = 251,
        blockData = 10
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_BLACK
t8 = {
    displayName = "Black Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2741
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 15
    },
    {
        blockId = 251,
        blockData = 15
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_TAN
t8 = {
    displayName = "Tan Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2762
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 172,
        blockData = 0
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_LIGHT_BROWN
t8 = {
    displayName = "Light Brown Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2780
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 12
    },
    {
        blockId = 251,
        blockData = 12
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_DARK_BROWN
t8 = {
    displayName = "Dark Brown Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2801
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 7
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_YELLOW
t8 = {
    displayName = "Yellow Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2819
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 4
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_WHITE
t8 = {
    displayName = "White Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2837
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 251,
        blockData = 0
    },
    {
        blockId = 159,
        blockData = 0
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_GRAY
t8 = {
    displayName = "Gray Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2858
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 9
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CLAY_GREEN
t8 = {
    displayName = "Green Clay",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2876
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 251,
        blockData = 5
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.CONCRETE_GREEN
t8 = {
    displayName = "Green Concrete",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2894
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 251,
        blockData = 13
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.MARBLE
t8 = {
    displayName = "Marble",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2912
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 155,
        blockData = 0
    }
}
t9.greedyMesh = {
    textures = {}
}
t8.block = t9
t8.image = images.items.marble_image
t7[PINATA] = t8
PINATA = ItemType.MARBLE_PILLAR
t8 = {
    displayName = "Marble Pillar",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2931
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 155,
        blockData = 2
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SLATE_BRICK
t8 = {
    displayName = "Slate Brick",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2949
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 159,
        blockData = 11
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.TUFF_BRICKS
t8 = {
    displayName = "Tuff Bricks",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2967
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 98,
        blockData = 1
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SLATE_TILES
t8 = {
    displayName = "Slate Tiles",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 2985
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 168,
        blockData = 2
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SAND
t8 = {
    displayName = "Sand",
    footstepSound = BlockFootstepSound.SAND
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3003
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 12,
        blockData = 0
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GRAVEL
t8 = {
    displayName = "Gravel",
    footstepSound = BlockFootstepSound.SAND
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3021
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 13
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.RED_SAND
t8 = {
    displayName = "Red Sand",
    footstepSound = BlockFootstepSound.SAND
}
t9 = {
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createPlaceAudioPlayers() -- line: 3041
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 12,
        blockData = 1
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SANDSTONE
t8 = {
    displayName = "Sandstone",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3055
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 24,
        blockData = 0
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SANDSTONE_POLISHED
t8 = {
    displayName = "Sandstone Polished",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3073
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 98,
        blockData = 2
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SANDSTONE_SMOOTH
t8 = {
    displayName = "Sandstone Smooth",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3091
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 98,
        blockData = 3
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.RED_SANDSTONE
t8 = {
    displayName = "Red Sandstone",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3109
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 179,
        blockData = 0
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.RED_SANDSTONE_POLISHED
t8 = {
    displayName = "Red Sandstone Polished",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3127
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 168
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.RED_SANDSTONE_SMOOTH
t8 = {
    displayName = "Red Sandstone Smooth",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3144
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 168,
        blockData = 1
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SNOW
t8 = {
    displayName = "Snow",
    footstepSound = BlockFootstepSound.SNOW
}
t9 = {
    health = 1,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createPlaceAudioPlayers() -- line: 3162
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.SNOW_FOOTSTEP_1, GameSound.SNOW_FOOTSTEP_2, GameSound.SNOW_FOOTSTEP_3, GameSound.SNOW_FOOTSTEP_4)
end

t9.greedyMesh = {
    textures = { "SnowMaterialnew" }
}
t9.minecraftConversions = {
    {
        blockId = 78
    },
    {
        blockId = 80
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.ICE
t8 = {
    displayName = "Ice",
    footstepSound = BlockFootstepSound.ICE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3181
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 79
    },
    {
        blockId = 212
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.WINTER_CROWN_ICE
t8 = {
    displayName = "Crown Ice",
    removeFromCustoms = true,
    image = images.blocks.ice.icon,
    footstepSound = BlockFootstepSound.ICE
}
t9 = {
    health = 1E+05,
    blastProof = true,
    blastResistance = 1E+07,
    disableInventoryPickup = true,
    noRegen = true,
    isImportantBlock = true,
    hideDamageTextures = true,
    seeThrough = true,
    breakType = BreakBlockDamageType.STONE,
    healthType = BlockHealthType.GLOBAL
}

function t9.createPlaceAudioPlayers() -- line: 3211
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

function t9.createHitAudioPlayers() -- line: 3214
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.HIT_FROZEN_BLOCK)
end

function t9.createBreakAudioPlayers() -- line: 3217
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.BREAK_FROZEN_BLOCK)
end

t9.greedyMesh = {
    textures = { images.blocks.ice.s }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.YETI_DEN_SNOW
t8 = {
    displayName = "Packed Snow",
    removeFromCustoms = true,
    image = images.blocks.snow.icon,
    footstepSound = BlockFootstepSound.SNOW
}
t9 = {
    noSuffocation = true,
    blastResistance = 0.25,
    disableInventoryPickup = true,
    noRegen = true,
    breakType = BreakBlockDamageType.STONE,
    health = YetiBalance.DEN_BLOCK_HEALTH
}

function t9.createHitAudioPlayers() -- line: 3237
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.HIT_FROZEN_BLOCK)
end

function t9.createBreakAudioPlayers() -- line: 3240
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.BREAK_FROZEN_BLOCK)
end

t9.greedyMesh = {
    textures = { images.blocks.snow.s }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.WINTER_CROWN_WALL_ICE
t8 = {
    displayName = "Ice Wall",
    removeFromCustoms = true,
    image = images.blocks.ice.icon,
    footstepSound = BlockFootstepSound.ICE
}
t9 = {
    health = 1,
    blastResistance = 0.25,
    disableInventoryPickup = true,
    noRegen = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3259
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

function t9.createHitAudioPlayers() -- line: 3262
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.HIT_FROZEN_BLOCK)
end

function t9.createBreakAudioPlayers() -- line: 3265
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.BREAK_FROZEN_BLOCK)
end

t9.greedyMesh = {
    textures = { images.blocks.ice.s }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.ICE_BRICKS
t8 = {
    displayName = "Ice Bricks",
    footstepSound = BlockFootstepSound.ICE
}
t9 = {
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3278
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 174
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.TNT
t8 = {
    displayName = "TNT",
    footstepSound = BlockFootstepSound.SAND
}
t9 = {
    health = 1,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 3295
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.WOOL_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SIEGE_TNT
t8 = {
    displayName = "Siege TNT",
    sharingDisabled = true,
    footstepSound = BlockFootstepSound.SAND
}
t9 = {
    health = 1,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 3309
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.WOOL_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.BLASTPROOF_CERAMIC
t8 = {
    displayName = "Blastproof Ceramic",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 20,
    regenSpeed = 0.1,
    blastProof = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3324
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 8014
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SLIME_BLOCK
t8 = {
    displayName = "Slime Block",
    image = images.kits.gingerbread_man.gumdrop_bounce_pad_image,
    footstepSound = BlockFootstepSound.SAND
}
t9 = {
    health = 1,
    fallDamageMultiplier = 0,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createPlaceAudioPlayers() -- line: 3344
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.SLIME_BLOCK_PLACE)
end

function t9.createHitAudioPlayers() -- line: 3347
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.SLIME_BLOCK_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.elasticity = {
    elasticityPercent = 0.7,
    bounceSound = GameSound.SLIME_BLOCK_BOUNCE
}
t9.minecraftConversions = {
    {
        blockId = 165
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.MAGIC_GLASS
t8 = {
    displayName = "Magic Glass",
    description = "Blast Proof. Attacks and projectiles phase through this magic window!",
    footstepSound = BlockFootstepSound.VOID
}
t9 = {
    health = 20,
    blastProof = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 3370
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.MAGIC_GLASS_PLACE_1, GameSound.MAGIC_GLASS_PLACE_2, GameSound.MAGIC_GLASS_PLACE_3)
end

function t9.createHitAudioPlayers() -- line: 3373
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.MAGIC_GLASS_HIT_1, GameSound.MAGIC_GLASS_HIT_2, GameSound.MAGIC_GLASS_HIT_3, GameSound.MAGIC_GLASS_HIT_4)
end

function t9.createBreakAudioPlayers() -- line: 3376
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.MAGIC_GLASS_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 12024
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.MELON_SEEDS] = {
    displayName = "Melon Seeds",
    image = images.kits.farmer_cletus.melon_seeds_image,
    placesBlock = {
        blockType = ItemType.MELON
    }
}
PINATA = ItemType.MELON
t8 = {
    displayName = "Melon"
}
t9 = {
    health = 5,
    denyPlaceOn = true,
    seeThrough = true,
    disableFlamableByTeammates = true,
    disableInventoryPickup = true,
    hideDamageTextures = true,
    flammable = true,
    flameSpreadStopChance = 0.4,
    breakType = BreakBlockDamageType.WOOD,
    placedBy = {
        itemType = ItemType.MELON_SEEDS
    }
}

function t9.createPlaceAudioPlayers() -- line: 3406
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.CROP_PLANT_1, GameSound.CROP_PLANT_2, GameSound.CROP_PLANT_3)
end

t9.minecraftConversions = {
    {
        blockId = 8015
    }
}
t8.block = t9
t8.image = images.items.melon_image
t7[PINATA] = t8
t7[ItemType.CARROT_SEEDS] = {
    displayName = "Carrot Seeds",
    image = images.kits.farmer_cletus.carrot_seeds_image,
    placesBlock = {
        blockType = ItemType.CARROT
    }
}
t7[ItemType.CHICKEN_EGG] = {
    displayName = "Egg",
    sharingDisabled = true,
    image = images.kits.taliyah.chicken_egg_image,
    placesBlock = {
        blockType = ItemType.CHICKEN_EGG_BLOCK
    }
}
PINATA = ItemType.CHICKEN_EGG_BLOCK
t8 = {
    displayName = "Egg"
}
t9 = {
    health = 1,
    denyPlaceOn = true,
    seeThrough = true,
    disableFlamableByTeammates = true,
    disableEnemyInventoryPickup = true,
    unbreakableByTeammates = true,
    flammable = true,
    flameSpreadStopChance = 0.4,
    breakType = BreakBlockDamageType.WOOD,
    placedBy = {
        itemType = ItemType.CHICKEN_EGG
    }
}

function t9.createPlaceAudioPlayers() -- line: 3445
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.CHICKEN_EGG_CRACK)
end

t9.minecraftConversions = {
    {
        blockId = 8016
    }
}
t8.block = t9
t8.image = images.items.carrots.carrot_image
t7[PINATA] = t8
t7[ItemType.CHICKEN_DEPLOY] = {
    displayName = "Chicken",
    sharingDisabled = true,
    enablePersonalChest = true,
    image = images.kits.taliyah.items.chicken_deploy_image,
    projectileSource = {
        fireDelaySec = 0.3,
        projectileType = function() -- projectileType | line: 3463
            return "deploy_chicken"
        end,
        ammoItemTypes = { ItemType.CHICKEN_DEPLOY },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        },
        thirdPerson = {
            fireAnimation = AnimationType.THROW_CHICKEN,
            idleAnimation = AnimationType.HOLD_CHICKEN
        }
    }
}
PINATA = ItemType.CARROT
t8 = {
    displayName = "Carrot"
}
t9 = {
    health = 5,
    denyPlaceOn = true,
    seeThrough = true,
    disableFlamableByTeammates = true,
    disableInventoryPickup = true,
    hideDamageTextures = true,
    flammable = true,
    flameSpreadStopChance = 0.4,
    breakType = BreakBlockDamageType.WOOD,
    placedBy = {
        itemType = ItemType.CARROT_SEEDS
    }
}

function t9.createPlaceAudioPlayers() -- line: 3490
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.CROP_PLANT_1, GameSound.CROP_PLANT_2, GameSound.CROP_PLANT_3)
end

t9.minecraftConversions = {
    {
        blockId = 8016
    }
}
t8.block = t9
t8.image = images.items.carrots.carrot_image
t7[PINATA] = t8
t7[ItemType.WATERING_CAN] = {
    displayName = "Watering Can",
    image = images.kits.farmer_cletus.watering_can_image
}
t7[ItemType.HAMMER] = {
    displayName = "Hammer",
    sharingDisabled = true,
    fortifiesBlock = true,
    keepOnDeath = true,
    image = images.weapons.hammers.hammer_image
}
t7[ItemType.APPLE] = {
    displayName = "Health Apple",
    image = images.kits.baker.apple_image,
    consumable = {
        consumeTime = 1,
        requiresMissingHealth = true
    },
    maxStackSize = {
        amount = 3
    }
}
t7[ItemType.BIG_APPLE] = {
    displayName = "The Big Apple",
    description = "You'll be full after this",
    image = images.items.big_apple_image,
    consumable = {
        consumeTime = 2.75,
        requiresMissingHealth = true
    },
    maxStackSize = {
        amount = 2
    }
}
t7[ItemType.PIE] = {
    displayName = "Speed Pie",
    image = images.kits.baker.pie_image,
    consumable = {
        consumeTime = 0.8
    }
}
t7[ItemType.ZIPLINE] = {
    displayName = "Zipline Launcher",
    image = images.weapons.zipline.zipline_base_image,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 3549
            return "zipline"
        end,
        ammoItemTypes = { ItemType.ZIPLINE },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            aimAnimation = AnimationType.FP_CROSSBOW_AIM,
            fireAnimation = AnimationType.FP_CROSSBOW_FIRE
        }
    }
}
PINATA = ItemType.ZIPLINE_BASE
t8 = {
    displayName = "Zipline Base",
    image = images.weapons.zipline.zipline_base_image
}
t9 = {
    blastProof = true,
    seeThrough = true,
    disableInventoryPickup = true,
    health = 20,
    breakType = BreakBlockDamageType.WOOD
}

function t9.createHitAudioPlayers() -- line: 3568
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.minecraftConversions = {
    {
        blockId = 8017
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.GUITAR] = {
    displayName = "Guitar",
    sharingDisabled = true,
    image = images.kits.melody.abilities.guitar_ability_icon,
    cooldownId = CooldownId.MELODY
}
PINATA = ItemType.CANNON
t8 = {
    displayName = "Cannon",
    image = images.weapons.cannon.cannon_image
}
t9 = {
    seeThrough = true,
    health = 8,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 3591
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.rotateBasedOnCamera = {
    localForwardDirection = Vector3.new(-1, 0, 0)
}
t9.collectionServiceTags = { "cannon" }
t9.minecraftConversions = {
    {
        blockId = 8018
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.MANUAL_CANNON] = {
    displayName = "Manual Cannon",
    description = "Shoots a single TNT at a time",
    image = images.weapons.cannon.manual_cannon_image,
    block = {
        health = 50,
        unbreakableByTeammates = true,
        disableInventoryPickup = true,
        noSuffocation = true,
        denyPlaceOn = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 12011
            }
        },
        collectionServiceTags = { "cannon-type" }
    }
}
t7[ItemType.AUTO_CANNON] = {
    displayName = "Auto Cannon",
    description = "Automatically fires TNT on an interval",
    image = images.weapons.cannon.auto_cannon_image,
    block = {
        health = 100,
        unbreakableByTeammates = true,
        disableInventoryPickup = true,
        noSuffocation = true,
        denyPlaceOn = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 12012
            }
        },
        collectionServiceTags = { "cannon-type" }
    }
}
t7[ItemType.SPREAD_CANNON] = {
    displayName = "Spread Cannon",
    description = "Rapidly fires three TNT at a time",
    image = images.weapons.cannon.spread_cannon_image,
    block = {
        health = 150,
        unbreakableByTeammates = true,
        disableInventoryPickup = true,
        noSuffocation = true,
        denyPlaceOn = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 12013
            }
        },
        collectionServiceTags = { "cannon-type" }
    }
}
t7[ItemType.PARTY_CANNON] = {
    displayName = "Firework Cannon",
    description = "Now it's really a party.",
    image = images.ui.party.party_cannon_image,
    block = {
        health = 300,
        unbreakableByTeammates = true,
        disableInventoryPickup = true,
        noSuffocation = true,
        denyPlaceOn = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 12018
            }
        },
        collectionServiceTags = { "cannon-type" }
    }
}
PINATA = ItemType.BALLISTA
t8 = {
    displayName = "Ballista",
    image = images.weapons.ballista_image
}
t9 = {
    seeThrough = true,
    health = 8,
    disableInventoryPickup = false,
    noSuffocation = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 3679
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "Ballista" }
t9.projectileSource = {
    fireDelaySec = 1.8,
    projectileType = function() -- projectileType | line: 3687
        return "ballista_projectile"
    end,
    launchSound = {
        GameSound.BALLISTA_FIRE_1,
        GameSound.BALLISTA_FIRE_2,
        GameSound.BALLISTA_FIRE_3,
        GameSound.BALLISTA_FIRE_4
    },
    relativeOverride = {
        relX = 0,
        relY = 0,
        relZ = 0
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.BALLISTA_AMMO] = {
    displayName = "Explosive Arrow",
    description = "Explosive ballista ammunition to smash through enemy defenses",
    hotbarFillRight = true,
    image = images.items.ballista_ammo_image
}
PINATA = ItemType.EXCALIBUR
t8 = {
    displayName = "Excalibur",
    image = ""
}
t9 = {
    seeThrough = true,
    health = 8,
    disableInventoryPickup = true,
    noSuffocation = true,
    unbreakable = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 3712
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "Excalibur" }
t8.block = t9
t7[PINATA] = t8
t7[ItemType.BALLOON] = {
    displayName = "Balloon",
    description = "Use up to three times to gain slowfall and jump boost.",
    balloon = true,
    image = images.weapons.balloon_image,
    cooldownId = CooldownId.BALLOON,
    maxStackSize = {
        amount = 5,
        shouldDropExtras = false
    }
}
t7[ItemType.ANNIVERSARY_BALLOON] = {
    displayName = "Balloon",
    description = "Use up to three times to gain slowfall and jump boost.",
    balloon = true,
    image = BedwarsImageId.ANNIVERSARY_BALLOON_LOBBY_GADGET,
    cooldownId = CooldownId.BALLOON,
    maxStackSize = {
        amount = 3
    }
}
t7[ItemType.LASSO] = {
    displayName = "Lasso",
    sharingDisabled = true,
    image = images.weapons.lasso.lasso_image,
    cooldownId = CooldownId.LASSO_THROW,
    projectileSource = {
        fireDelaySec = 8,
        maxStrengthChargeSec = 0.5,
        minStrengthScalar = 0.5,
        walkSpeedMultiplier = 0.25,
        projectileType = function() -- projectileType | line: 3750
            return "lasso"
        end,
        firstPerson = {
            aimAnimation = AnimationType.FP_LASSO_CHARGE,
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.WIZARD_STAFF] = {
    displayName = "Wizard Staff I",
    sharingDisabled = true,
    image = images.kits.wizard.wizard_staff_image,
    multiProjectileSource = {
        electric_orb = {
            fireDelaySec = 1,
            projectileType = function() -- projectileType | line: 3769
                return "electric_orb"
            end,
            thirdPerson = {
                fireAnimation = AnimationType.WIZARD_BALL_CAST
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            },
            cooldownId = CooldownId.WIZARD_STAFF
        },
        lightning_strike = {
            fireDelaySec = 1,
            projectileType = function() -- projectileType | line: 3782
                return "lightning_strike"
            end,
            thirdPerson = {
                fireAnimation = AnimationType.WIZARD_LIGHTNING_CAST
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            },
            cooldownId = CooldownId.WIZARD_STAFF
        }
    }
}
t7[ItemType.WIZARD_STAFF_2] = {
    displayName = "Wizard Staff II",
    sharingDisabled = true,
    image = images.kits.wizard.wizard_staff_2_image,
    multiProjectileSource = {
        electric_orb = {
            fireDelaySec = 1,
            projectileType = function() -- projectileType | line: 3802
                return "electric_orb"
            end,
            thirdPerson = {
                fireAnimation = AnimationType.WIZARD_BALL_CAST
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            },
            cooldownId = CooldownId.WIZARD_STAFF
        },
        lightning_strike = {
            fireDelaySec = 1,
            projectileType = function() -- projectileType | line: 3815
                return "lightning_strike"
            end,
            thirdPerson = {
                fireAnimation = AnimationType.WIZARD_LIGHTNING_CAST
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            },
            cooldownId = CooldownId.WIZARD_STAFF
        }
    },
    replaces = { ItemType.WIZARD_STAFF }
}
t7[ItemType.WIZARD_STAFF_3] = {
    displayName = "Wizard Staff III",
    sharingDisabled = true,
    image = images.kits.wizard.wizard_staff_3_image,
    multiProjectileSource = {
        electric_orb = {
            fireDelaySec = 1,
            projectileType = function() -- projectileType | line: 3836
                return "electric_orb"
            end,
            thirdPerson = {
                fireAnimation = AnimationType.WIZARD_BALL_CAST
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            },
            cooldownId = CooldownId.WIZARD_STAFF
        },
        lightning_strike = {
            fireDelaySec = 1,
            projectileType = function() -- projectileType | line: 3849
                return "lightning_strike"
            end,
            thirdPerson = {
                fireAnimation = AnimationType.WIZARD_LIGHTNING_CAST
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            },
            cooldownId = CooldownId.WIZARD_STAFF
        }
    },
    replaces = {
        ItemType.WIZARD_STAFF,
        ItemType.WIZARD_STAFF_2
    }
}
t7[ItemType.TABLET] = {
    displayName = "Tablet",
    sharingDisabled = true,
    image = images.kits.drill.drill_controller_image
}
PINATA = ItemType.CAMERA_TURRET
t8 = {
    displayName = "Camera Turret",
    sharingDisabled = true,
    image = images.kits.vulcan.auto_turret_image
}
t9 = {
    seeThrough = true,
    health = 50,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    blastResistance = 2.915,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 3875
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = {
    "Turret",
    TurretId.VULCAN_TURRET
}
t9.projectileSource = {
    fireDelaySec = 0.2,
    projectileType = function() -- projectileType | line: 3885
        return "turretBullet"
    end,
    launchSound = { GameSound.TURRET_SHOOT },
    relativeOverride = {
        relX = 0,
        relY = 0,
        relZ = 0
    }
}
t9.minecraftConversions = {
    {
        blockId = 8019
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.FLAMETHROWER] = {
    displayName = "Flamethrower",
    sharingDisabled = true,
    image = images.weapons.flamethrower_image,
    cooldownId = CooldownId.FLAMETHROWER_USE
}
t7[ItemType.EMBER] = {
    displayName = "Ember",
    sharingDisabled = true,
    keepOnDeath = true,
    image = images.kits.ember.ember_image
}
t7[ItemType.FROST_CRYSTAL] = {
    displayName = "Frost Crystal",
    sharingDisabled = true,
    enablePersonalChest = true,
    keepOnDeath = true,
    keepOnDeathShare = FrostyHammerBalance.CRYSTALS_KEEP_ON_DEATH_SHARE,
    image = images.kits.adetunde.frost_crystal_image
}
t7[ItemType.RAVEN] = {
    displayName = "Raven",
    sharingDisabled = true,
    image = images.kits.raven.raven_cluster_bomb_icon
}
t7[ItemType.BEE_NET] = {
    displayName = "Bee Net",
    sharingDisabled = true,
    image = images.kits.beekeeper.bee_net_image
}
t7[ItemType.BEE] = {
    displayName = "Bee",
    sharingDisabled = true,
    image = images.kits.beekeeper.bee_image
}
PINATA = ItemType.BEEHIVE
t8 = {
    displayName = "Beehive",
    sharingDisabled = true,
    image = images.kits.beekeeper.beehive_image
}
t9 = {
    unbreakableByTeammates = true,
    disableEnemyInventoryPickup = true,
    seeThrough = true,
    rotateBasedOnPlayer = true,
    health = 25,
    maxPlaced = 5,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 3942
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "beehive" }
t9.minecraftConversions = {
    {
        blockId = 8020
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.BREWING_CAULDRON
t8 = {
    displayName = "Brewing Cauldron",
    sharingDisabled = true,
    image = images.items.brewing_cauldron_image
}
t9 = {
    unbreakableByTeammates = true,
    seeThrough = true,
    health = 25,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 3962
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "brewing_cauldron" }
t9.minecraftConversions = {
    {
        blockId = 8021
    }
}
t8.block = t9
t8.crafting = {
    recipes = {
        getRecipeMeta(ItemType.SLEEP_SPLASH_POTION),
        getRecipeMeta(ItemType.BIG_SHIELD),
        getRecipeMeta(ItemType.POISON_SPLASH_POTION),
        getRecipeMeta(ItemType.HEAL_SPLASH_POTION)
    }
}
t7[PINATA] = t8
t7[ItemType.ALCHEMIST_FLASK] = {
    displayName = "Alchemist Flask",
    sharingDisabled = true,
    image = BedwarsImageId.ALCHEMIST_FLASK,
    imageRect = {
        offset = Vector2.new(192, 0),
        size = Vector2.new(576, 576)
    },
    maxStackSize = {
        amount = 16
    }
}
t7[ItemType.JADE_HAMMER] = {
    displayName = "Jade Hammer I",
    description = "Launch into the air and slam down. Higher launches deal more damage.",
    sharingDisabled = true,
    image = images.kits.jade.jade_hammer_2_image,
    cooldownId = CooldownId.JADE_HAMMER,
    firstPerson = {
        verticalOffset = -1.2
    }
}
t7[ItemType.JADE_HAMMER_2] = {
    displayName = "Jade Hammer II",
    description = "A stronger Jade Hammer with more damage, mobility, and knockup.",
    sharingDisabled = true,
    image = images.kits.jade.jade_hammer_2_image,
    cooldownId = CooldownId.JADE_HAMMER,
    firstPerson = {
        verticalOffset = -1.2
    },
    replaces = { ItemType.JADE_HAMMER }
}
t7[ItemType.JADE_HAMMER_3] = {
    displayName = "Jade Hammer III",
    description = "The strongest Jade Hammer, with maximum damage, mobility, and knockup.",
    sharingDisabled = true,
    image = images.kits.jade.jade_hammer_2_image,
    cooldownId = CooldownId.JADE_HAMMER,
    firstPerson = {
        verticalOffset = -1.2
    },
    replaces = { ItemType.JADE_HAMMER_2 }
}
t7[ItemType.WARRIOR_HELMET] = {
    displayName = "Warrior Helmet",
    armor = {
        damageReductionMultiplier = 0.24,
        slot = ArmorSlot.HELMET
    },
    image = images.kits.warrior.warrior_helmet_image
}
t7[ItemType.WARRIOR_CHESTPLATE] = {
    displayName = "Warrior Chestplate",
    image = images.kits.warrior.warrior_chestplate_image,
    armor = {
        damageReductionMultiplier = 0.36,
        slot = ArmorSlot.CHESTPLATE
    }
}
t7[ItemType.WARRIOR_BOOTS] = {
    displayName = "Warrior Boots",
    armor = {
        damageReductionMultiplier = 0.2,
        slot = ArmorSlot.BOOTS
    },
    image = images.kits.warrior.warrior_boots_image
}
t7[ItemType.BAGUETTE] = {
    displayName = "Knockback Baguette",
    image = images.kits.baker.baguette_image,
    sword = {
        damage = 1,
        attackSpeed = 0.4,
        knockbackMultiplier = {
            horizontal = 1.5,
            vertical = 1.2
        },
        swingSounds = { GameSound.BAGUETTE_SWING }
    },
    firstPerson = {
        scale = 0.8
    }
}
t7[ItemType.SPIRIT] = {
    displayName = "Spirit",
    sharingDisabled = true,
    image = images.kits.spirit_catcher.spirit_image,
    maxStackSize = {
        amount = 8
    },
    projectileSource = {
        fireDelaySec = 0.6,
        maxStrengthChargeSec = 1.5,
        minStrengthScalar = 0.2,
        projectileType = function() -- projectileType | line: 4071
            return "deploy_spirit"
        end,
        ammoItemTypes = { ItemType.SPIRIT },
        launchSound = { GameSound.TELEPEARL_THROW }
    }
}
t7[ItemType.SPIRIT_LANTERN] = {
    displayName = "Spirit Jar",
    description = "Release regenerating spirits. Fusions haunt for 6s. Your sword hits spend ghosts for crits; larger fusions give stronger bonuses, direct arrows give half. Unused ghosts refund 13s recharge each on expiry or target death.",
    sharingDisabled = true,
    image = images.kits.spirit_catcher.spirit_jar,
    maxStackSize = {
        amount = 1
    },
    projectileSource = {
        maxStrengthChargeSec = 1.5,
        minStrengthScalar = 0.2,
        projectileType = function() -- projectileType | line: 4090
            return "lantern_spirit"
        end,
        fireDelaySec = SpiritCatcherBalance.ThrowCooldown,
        launchSound = { GameSound.TELEPEARL_THROW },
        blockingStatusEffects = { StatusEffectType.SILENCE }
    },
    firstPerson = {
        scale = 0.85
    }
}
PINATA = ItemType.TESLA_TRAP
t8 = {
    displayName = "Tesla Coil Trap",
    image = images.kits.defender.grave_trap_image
}
t9 = {
    seeThrough = true,
    health = 18,
    disableInventoryPickup = true,
    maxPlaced = 1,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 4108
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "tesla-trap" }
t9.minecraftConversions = {
    {
        blockId = 8022
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.CHARGE_SHIELD] = {
    displayName = "Charge Shield",
    image = images.items.shields.charge_shield_image,
    firstPerson = {
        scale = 0.8
    },
    cooldownId = CooldownId.CHARGE_SHIELD
}
t7[ItemType.ROCKET_LAUNCHER] = {
    displayName = "Rocket Launcher",
    image = images.weapons.rocket.rocket_launcher_image,
    projectileSource = {
        fireDelaySec = 2.2,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        activeReload = true,
        projectileType = function() -- projectileType | line: 4133
            return "rocket_launcher_missile"
        end,
        ammoItemTypes = { ItemType.ROCKET_LAUNCHER_MISSILE },
        launchSound = { GameSound.ROCKET_LAUNCHER_FIRE }
    }
}
t7[ItemType.ROCKET_LAUNCHER_MISSILE] = {
    displayName = "Rocket",
    hotbarFillRight = true,
    image = images.weapons.rocket.rocket_launcher_missile_image
}
t7[ItemType.GRENADE_LAUNCHER] = {
    displayName = "Rocket Launcher",
    image = images.weapons.glitch.glitch_grenade_launcher_image,
    projectileSource = {
        fireDelaySec = 2.2,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        activeReload = true,
        projectileType = function() -- projectileType | line: 4153
            return "stun_grenade"
        end,
        ammoItemTypes = { ItemType.STUN_GRENADE },
        launchSound = { GameSound.CARROT_LAUNCHER_FIRE },
        thirdPerson = {
            fireAnimation = AnimationType.ROCKET_LAUNCHER_SHOT,
            aimAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
        }
    }
}
t7[ItemType.STUN_GRENADE] = {
    displayName = "Stun Grenade",
    hotbarFillRight = true,
    image = images.weapons.glitch.glitch_stun_grenade_image
}
t7[ItemType.TORNADO_LAUNCHER] = {
    displayName = "Tornado Launcher",
    description = "Launch a mini tornado that deals damage & launches up any players caught in its path.",
    image = images.weapons.hair_dryer_image,
    projectileSource = {
        fireDelaySec = 3,
        activeReload = true,
        projectileType = function() -- projectileType | line: 4178
            return "tornado_missile"
        end,
        launchSound = { GameSound.TORNADO_LAUNCHER_SHOOT },
        thirdPerson = {
            fireAnimation = AnimationType.TORNADO_LAUNCHER_SHOOT,
            aimAnimation = AnimationType.TORNADO_LAUNCHER_HOLD
        },
        launchScreenShake = {
            config = {
                magnitude = 0.07,
                duration = 0.15,
                cycles = 2
            }
        }
    },
    thirdPerson = {}
}
t7[ItemType.DRAGON_BREATH] = {
    displayName = "Dragon Breath",
    description = "Source of the void energy",
    projectileSource = {
        fireDelaySec = 3,
        activeReload = true,
        projectileType = function() -- projectileType | line: 4202
            return "dragon_breath"
        end,
        launchSound = { GameSound.TORNADO_LAUNCHER_SHOOT }
    }
}
t7[ItemType.PORTAL_GUN] = {
    displayName = "Portal Gun",
    description = "Create portal rifts that can be linked and traveled between.",
    image = images.weapons.portal_gun_image,
    projectileSource = {
        fireDelaySec = 3,
        activeReload = true,
        projectileType = function() -- projectileType | line: 4215
            return "portal_projectile"
        end,
        thirdPerson = {
            fireAnimation = AnimationType.TORNADO_LAUNCHER_SHOOT,
            aimAnimation = AnimationType.TORNADO_LAUNCHER_HOLD
        }
    }
}
t7[ItemType.IMPULSE_GRENADE] = {
    displayName = "Impulse Grenade",
    description = "Delayed explosive grenade that deals little damage but massive knockback.",
    image = images.weapons.impulse.impulse_grenade_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.4,
        projectileType = function() -- projectileType | line: 4231
            return "impulse_grenade"
        end,
        ammoItemTypes = { ItemType.IMPULSE_GRENADE },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {}
    }
}
t7[ItemType.WATER_BALLOON] = {
    displayName = "Water Balloon",
    description = "Balloon filled with water.",
    image = images.weapons.water_balloons.water_balloon_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.4,
        projectileType = function() -- projectileType | line: 4248
            return "water_balloon"
        end,
        ammoItemTypes = { ItemType.WATER_BALLOON },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {}
    }
}
t7[ItemType.SLIME_WATER_BALLOON] = {
    displayName = "Slime Balloon",
    description = "Balloon filled with slime.",
    image = images.weapons.water_balloons.slime_water_balloon_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.4,
        projectileType = function() -- projectileType | line: 4265
            return "slime_water_balloon"
        end,
        ammoItemTypes = { ItemType.SLIME_WATER_BALLOON },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {}
    }
}
t7[ItemType.FROST_WATER_BALLOON] = {
    displayName = "Water Balloon",
    description = "Balloon filled with water.",
    image = images.weapons.water_balloons.frost_water_balloon_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.4,
        projectileType = function() -- projectileType | line: 4282
            return "frost_water_balloon"
        end,
        ammoItemTypes = { ItemType.FROST_WATER_BALLOON },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {}
    }
}
t7[ItemType.EMPTY_BALLOON] = {
    displayName = "Empty Balloon",
    description = "Can fill water at Water Tank.",
    image = images.items.empty_balloon_image
}
t7[ItemType.SMOKE_GRENADE] = {
    displayName = "Smoke Grenade",
    description = "Creates a blast of smoke where it lands.",
    image = images.kits.smoke.smoke_grenade_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.4,
        projectileType = function() -- projectileType | line: 4304
            return "smoke_grenade"
        end,
        ammoItemTypes = { ItemType.SMOKE_GRENADE },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {}
    }
}
t7[ItemType.HOT_POTATO] = {
    displayName = "Hot Potato",
    description = "Harmful potato that damages the player carrying it. Explodes when the holder dies.",
    sharingDisabled = true,
    removeFromCustoms = true,
    image = images.weapons.hot_potato_icon,
    maxStackSize = {
        amount = 1
    },
    sword = {
        damage = 0,
        attackSpeed = 0.75,
        knockbackMultiplier = {
            horizontal = 2,
            vertical = 1
        },
        chargedAttack = {
            minChargeTimeSec = 0.5,
            maxChargeTimeSec = 1,
            walkSpeedModifier = {
                multiplier = 0.95,
                delay = 0.25
            },
            chargedSwingAnimations = { AnimationType.HEAVENLY_SWORD_SWING },
            firstPersonChargedSwingAnimations = { AnimationType.FP_HEAVENLY_SWORD_SWING }
        }
    },
    projectileSource = {
        fireDelaySec = 1,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.6,
        projectileType = function(_) -- projectileType | line: 4344
            return "hot_potato"
        end,
        ammoItemTypes = { ItemType.HOT_POTATO },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {
            fireAnimation = AnimationType.GRENADE_THROW
        }
    },
    firstPerson = {
        scale = 0.8
    }
}
t7[ItemType.SLEEP_SPLASH_POTION] = {
    displayName = "Sleep Splash Potion",
    description = "Places players hit by the potion in a sleep state until the effect wears off.",
    image = images.weapons.splash_potions.sleep_splash_potion_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.7,
        projectileType = function() -- projectileType | line: 4369
            return "sleep_splash_potion"
        end,
        ammoItemTypes = { ItemType.SLEEP_SPLASH_POTION },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {}
    },
    maxStackSize = {
        amount = 3
    }
}
t7[ItemType.POISON_SPLASH_POTION] = {
    displayName = "Poison Splash Potion",
    description = "Splash potion that deals damage over time to enemies in the splash area.",
    image = images.weapons.splash_potions.poison_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.7,
        projectileType = function() -- projectileType | line: 4389
            return "poison_splash_potion"
        end,
        ammoItemTypes = { ItemType.POISON_SPLASH_POTION },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {}
    },
    maxStackSize = {
        amount = 2
    }
}
t7[ItemType.HEAL_SPLASH_POTION] = {
    displayName = "Heal Splash Potion",
    description = "Splash potion that heals anyone inside the splash area.",
    image = images.weapons.splash_potions.heal_splash_potion_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.7,
        projectileType = function() -- projectileType | line: 4409
            return "heal_splash_potion"
        end,
        ammoItemTypes = { ItemType.HEAL_SPLASH_POTION },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {}
    },
    maxStackSize = {
        amount = 3
    }
}
t7[ItemType.KNOCKBACK_FISH] = {
    displayName = "Knockback Fish",
    description = "Deals massive knockback but minimal damage.",
    image = images.ui.common.diamond_icon,
    sword = {
        damage = 1,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN,
        knockbackMultiplier = {
            horizontal = 2
        },
        swingSounds = { GameSound.BAGUETTE_SWING }
    },
    firstPerson = {
        scale = 0.8
    }
}

local INVISIBILITY_POTION = ItemType.INVISIBILITY_POTION

BaseItems = {
    displayName = "Invisiblity Potion",
    description = "Drink to gain the effects of invisibility.",
    image = images.kits.alchemist.invisibility_potion_image,
    consumable = {
        consumeTime = 0.8,
        potion = true,
        statusEffect = {
            duration = 30,
            statusEffectType = StatusEffectType.INVISIBILITY
        }
    }
}
BaseItems.crafting = {
    recipe = recipes[ItemType.INVISIBILITY_POTION]
}
BaseItems.maxStackSize = {
    amount = 2
}
t7[INVISIBILITY_POTION] = BaseItems
PINATA = ItemType.SERPENTS_TOUCH_POTION
t8 = {
    displayName = "Serpent's Touch"
}
t8.description = "A deadly toxin that inflicts lingering pain on those struck by the user’s weapon. (" .. tostring(BlackMarketeerBalance.SERPENTS_TOUCH_POTION_DURATION) .. " seconds)"
t8.image = images.items.potions.serpents_touch_potion_image
t8.consumable = {
    consumeTime = 0.8,
    potion = true,
    statusEffect = {
        statusEffectType = StatusEffectType.SERPENTS_TOUCH_POTION,
        duration = BlackMarketeerBalance.SERPENTS_TOUCH_POTION_DURATION
    }
}
t8.maxStackSize = {
    amount = 2
}
t7[PINATA] = t8
PINATA = ItemType.FURY_POTION
t8 = {
    displayName = "Fury Potion"
}
t8.description = "A potent mixture that fills the user with uncontrollable rage and power.  Increases attack speed by " .. tostring(MathUtil.roundToDecimalPlaces(BlackMarketeerBalance.FURY_POTION_ATTACK_SPEED_MULTIPLIER - 1, 1) * 100) .. " % for (" .. tostring(BlackMarketeerBalance.FURY_POTION_DURATION) .. " seconds)"
t8.image = images.items.potions.fury_potion_image
t8.consumable = {
    consumeTime = 0.8,
    potion = true,
    statusEffect = {
        statusEffectType = StatusEffectType.FURY_POTION,
        duration = BlackMarketeerBalance.FURY_POTION_DURATION
    }
}
t8.maxStackSize = {
    amount = 2
}
t7[PINATA] = t8
t7[ItemType.LARGE_ROCK] = {
    displayName = "Large Rock (Very)",
    image = images.weapons.lasso.lasso_heavy,
    projectileSource = {
        fireDelaySec = 0.4,
        projectileType = function() -- projectileType | line: 4501
            return "large_rock"
        end,
        ammoItemTypes = { ItemType.LARGE_ROCK },
        launchSound = { GameSound.NEW_BOW_FIRE }
    }
}
t7[ItemType.THROWABLE_BRIDGE] = {
    displayName = "Portable Bridge",
    image = images.weapons.glitch.glitch_throwable_bridge_image,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 4513
            return "throwable_bridge"
        end,
        ammoItemTypes = { ItemType.THROWABLE_BRIDGE }
    }
}
PINATA = ItemType.LUCKY_BLOCK
t8 = {
    displayName = "Lucky Block"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 15,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 4526
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.LUCKY_BLOCK_BREAK)
end

t9.collectionServiceTags = { "LuckyBlock" }
t9.greedyMesh = {
    textures = {}
}
t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 1
        }
    }
}
t9.minecraftConversions = {
    {
        blockId = 9000
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.PURPLE_LUCKY_BLOCK
t8 = {
    displayName = "Purple Lucky Block"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 30,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 4550
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.LUCKY_BLOCK_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 4
        }
    },
    allowedRarity = {
        LuckyBlockRarity.RARE,
        LuckyBlockRarity.EPIC,
        LuckyBlockRarity.LEGENDARY
    },
    allowedPolarity = {
        LuckyBlockPolarity.POSITIVE,
        LuckyBlockPolarity.NEUTRAL
    }
}
t9.minecraftConversions = {
    {
        blockId = 9001
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.LUCKY_BLOCK_TRAP
t8 = {
    displayName = "Lucky Block Trap"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 15,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 4575
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 9002
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.VACUUM] = {
    displayName = "Vacuum",
    description = "Used to capture a ghost. If a ghost is already caught, you can fire the ghost to deal damage.",
    sharingDisabled = true,
    image = images.kits.ghost_catcher.vacuum_image,
    projectileSource = {
        fireDelaySec = 0.8,
        walkSpeedMultiplier = 0.85,
        projectileType = function() -- projectileType | line: 4595
            return "ghost"
        end,
        maxStrengthChargeSec = GompyConstants.maxVacuumChargeSeconds,
        launchSound = { GameSound.GHOST_VACUUM_SHOOT },
        cooldownBar = {
            colorGradient = ColorSequence.new(Color3.fromRGB(235, 95, 180))
        },
        cooldownId = CooldownId.VACUUM_LAUNCH_GHOST
    }
}
t7[ItemType.SWAP_BALL] = {
    displayName = "Swap Ball",
    description = "Hit players with the ball to swap positions with them.",
    image = images.weapons.swap_ball_image,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 4613
            return "swap_ball"
        end,
        ammoItemTypes = { ItemType.SWAP_BALL },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.BANANA_PEEL] = {
    displayName = "Banana Peel",
    description = "Opponents that walk over the peel will ragdoll.",
    image = images.weapons.banana_peel_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 4631
            return "banana_peel"
        end,
        ammoItemTypes = { ItemType.BANANA_PEEL },
        launchSound = { GameSound.SWORD_SWING_1 }
    }
}
t7[ItemType.JUMP_BOOTS] = {
    displayName = "Jump Boots",
    image = images.items.boots.jump_boots_image,
    armor = {
        damageReductionMultiplier = 0.08,
        slot = ArmorSlot.BOOTS
    }
}
t7[ItemType.SPEED_BOOTS] = {
    displayName = "Speed Boots",
    image = images.items.boots.speed_boots_image,
    armor = {
        damageReductionMultiplier = 0.08,
        slot = ArmorSlot.BOOTS
    }
}
t7[ItemType.SHIELD_AXOLOTL] = {
    displayName = "Shield Axolotl",
    image = images.kits.axolotl.axolotl_blue_low
}
t7[ItemType.DAMAGE_AXOLOTL] = {
    displayName = "Damage Axolotl",
    image = images.kits.axolotl.axolotl_orange_low
}
t7[ItemType.BREAK_SPEED_AXOLOTL] = {
    displayName = "Break Speed Axolotl",
    image = images.kits.axolotl.axolotl_white_low
}
t7[ItemType.HEALTH_REGEN_AXOLOTL] = {
    displayName = "Health Regen Axolotl",
    image = images.kits.axolotl.axolotl_pink_low
}
PINATA = ItemType.SNAP_TRAP
t8 = {
    displayName = "Snap Trap",
    keepOnDeath = true,
    description = "Attach a hidden trap to floors, walls, or ceilings to root and ground an enemy, briefly disarm them, and mark them for a stronger next hit.",
    sharingDisabled = true,
    image = images.kits.trapper.snap_trap_image
}
t9 = {
    seeThrough = true,
    noSuffocation = true,
    health = 18,
    disableInventoryPickup = true,
    requiresSupportingBlock = true,
    denyPlaceOn = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 4680
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "snap_trap", "trapper_trap" }
t9.minecraftConversions = {
    {
        blockId = 8001
    }
}
t9.placementFaces = {
    Enum.NormalId.Bottom,
    Enum.NormalId.Top,
    Enum.NormalId.Left,
    Enum.NormalId.Right,
    Enum.NormalId.Front,
    Enum.NormalId.Back
}
t9.maxPlaced = TrapperTrapMeta[ItemType.SNAP_TRAP].maxPlaced
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.VENOM_TRAP
t8 = {
    displayName = "Venom Trap",
    keepOnDeath = true,
    description = "Attach a hidden trap to any block face to poison nearby enemies for up to 25 damage over 5 seconds, leaving at least 1 HP.",
    sharingDisabled = true,
    image = TrapperTrapMeta[ItemType.VENOM_TRAP].image
}
t9 = {
    seeThrough = true,
    noSuffocation = true,
    health = 18,
    disableInventoryPickup = true,
    requiresSupportingBlock = true,
    denyPlaceOn = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 4705
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "trapper_trap" }
t9.placementFaces = {
    Enum.NormalId.Bottom,
    Enum.NormalId.Top,
    Enum.NormalId.Left,
    Enum.NormalId.Right,
    Enum.NormalId.Front,
    Enum.NormalId.Back
}
t9.maxPlaced = TrapperTrapMeta[ItemType.VENOM_TRAP].maxPlaced
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.EXPLOSIVE_TRAP
t8 = {
    displayName = "Explosive Trap",
    keepOnDeath = true,
    description = "Attach a hidden explosive to any block face to damage and knock back enemies and break nearby blocks. Detonate Traps triggers all armed explosives after a short warning. Overlapping blasts each deal damage..",
    sharingDisabled = true,
    image = TrapperTrapMeta[ItemType.EXPLOSIVE_TRAP].image
}
t9 = {
    seeThrough = true,
    noSuffocation = true,
    health = 18,
    disableInventoryPickup = true,
    requiresSupportingBlock = true,
    denyPlaceOn = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 4727
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "trapper_trap" }
t9.placementFaces = {
    Enum.NormalId.Bottom,
    Enum.NormalId.Top,
    Enum.NormalId.Left,
    Enum.NormalId.Right,
    Enum.NormalId.Front,
    Enum.NormalId.Back
}
t9.maxPlaced = TrapperTrapMeta[ItemType.EXPLOSIVE_TRAP].maxPlaced
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.TELEPORT_BLOCK
t8 = {
    displayName = "Teleport Block",
    image = images.items.sacrophagus_image
}
t9 = {
    seeThrough = true,
    health = 8,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 4747
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "teleport_block" }
t9.minecraftConversions = {
    {
        blockId = 8002
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GARGOYLE_STATUE
t8 = {
    displayName = "Gargoyle Statue",
    sharingDisabled = true,
    image = images.kits.gargoyle.gargoyle_normal_chevrons
}
t9 = {
    seeThrough = true,
    health = 25,
    regenSpeed = 0.05,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 4764
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "gargoyle_statue" }
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GARGOYLE_STATUE_SWIFT
t8 = {
    displayName = "Small Gargoyle Statue",
    description = "Small statue, swift but fragile",
    sharingDisabled = true,
    image = images.kits.gargoyle.gargoyle_small_chevrons
}
t9 = {
    seeThrough = true,
    health = 25,
    regenSpeed = 0.05,
    rotateBasedOnPlayer = true,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 4781
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "gargoyle_statue" }
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GARGOYLE_STATUE_FIGHTER
t8 = {
    displayName = "Regular Gargoyle Statue",
    description = "Regular sized statue, weakened version of yourself",
    sharingDisabled = true,
    image = images.kits.gargoyle.gargoyle_normal_chevrons
}
t9 = {
    seeThrough = true,
    regenSpeed = 0.05,
    health = 50,
    rotateBasedOnPlayer = true,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 4799
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "gargoyle_statue" }
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GARGOYLE_STATUE_BREAKER
t8 = {
    displayName = "Giant Gargoyle Statue",
    description = "Giant statue with extra HP but lowered speed",
    sharingDisabled = true,
    image = images.kits.gargoyle.gargoyle_large_chevrons
}
t9 = {
    seeThrough = true,
    regenSpeed = 0.05,
    health = 100,
    rotateBasedOnPlayer = true,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 4817
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "gargoyle_statue" }
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.BIG_GARGOYLE_STATUE
t8 = {
    displayName = "Gargoyle Statue",
    description = "",
    sharingDisabled = true,
    image = images.kits.gargoyle.gargoyle_normal_chevrons
}
t9 = {
    seeThrough = true,
    health = 100,
    regenSpeed = 0.07,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 4835
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "gargoyle_statue", "CanNoclip" }
t8.block = t9
t7[PINATA] = t8
t7[ItemType.JUMP_POTION] = {
    displayName = "Jump Potion",
    image = images.items.potions.jump_potion_image,
    consumable = {
        consumeTime = 0.8,
        potion = true
    },
    maxStackSize = {
        amount = 2
    }
}
INVISIBILITY_POTION = ItemType.SPEED_POTION
BaseItems = {
    displayName = "Speed Potion",
    image = images.items.generic_speed_boost_image,
    consumable = {
        consumeTime = 0.8,
        potion = true
    }
}
BaseItems.crafting = {
    recipe = recipes[ItemType.SPEED_POTION]
}
BaseItems.maxStackSize = {
    amount = 2
}
t7[INVISIBILITY_POTION] = BaseItems
t7[ItemType.FISHING_ROD] = {
    displayName = "Fishing Rod",
    sharingDisabled = true,
    image = images.kits.fisherman.fishing_rod_image,
    projectileSource = {
        fireDelaySec = 0,
        projectileType = function() -- projectileType | line: 4879
            return "fisherman_bobber"
        end,
        launchSound = { GameSound.FISHING_ROD_CAST }
    },
    firstPerson = {
        verticalOffset = -1
    }
}
t7[ItemType.FISHING_ROD_1] = {
    displayName = "Beginner Fishing Rod",
    sharingDisabled = true,
    image = images.kits.fisherman.fishing_rod_image,
    projectileSource = {
        fireDelaySec = 1,
        projectileType = function() -- projectileType | line: 4894
            return "fisherman_bobber"
        end,
        launchSound = { GameSound.FISHING_ROD_CAST }
    },
    firstPerson = {
        verticalOffset = -1
    }
}
t7[ItemType.FISHING_ROD_2] = {
    displayName = "Novice Fishing Rod",
    sharingDisabled = true,
    image = images.kits.fisherman.fishing_rod_image,
    projectileSource = {
        fireDelaySec = 1,
        projectileType = function() -- projectileType | line: 4909
            return "fisherman_bobber"
        end,
        launchSound = { GameSound.FISHING_ROD_CAST }
    },
    firstPerson = {
        verticalOffset = -1
    },
    replaces = { ItemType.FISHING_ROD_1 }
}
t7[ItemType.FISHING_ROD_3] = {
    displayName = "Master Fishing Rod",
    sharingDisabled = true,
    image = images.kits.fisherman.fishing_rod_image,
    projectileSource = {
        fireDelaySec = 1,
        projectileType = function() -- projectileType | line: 4925
            return "fisherman_bobber"
        end,
        launchSound = { GameSound.FISHING_ROD_CAST }
    },
    firstPerson = {
        verticalOffset = -1
    },
    replaces = {
        ItemType.FISHING_ROD_2,
        ItemType.FISHING_ROD_1
    }
}
t7[ItemType.MINI_SHIELD] = {
    displayName = "Mini Shield",
    image = images.items.shields.mini_shield_image,
    consumable = {
        consumeTime = 0.8
    },
    maxStackSize = {
        amount = 2
    }
}
t7[ItemType.BIG_SHIELD] = {
    displayName = "Big Shield",
    image = images.items.shields.big_shield_image,
    consumable = {
        consumeTime = 1.8
    },
    maxStackSize = {
        amount = 2
    }
}
t7[ItemType.SPEAR] = {
    displayName = "Spear",
    sharingDisabled = true,
    image = images.weapons.spears.spear_image,
    maxStackSize = {
        amount = 10
    },
    projectileSource = {
        fireDelaySec = 0.7,
        maxStrengthChargeSec = 0.25,
        walkSpeedMultiplier = 0.2,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 4965
            return "spear"
        end,
        ammoItemTypes = { ItemType.SPEAR }
    }
}
t7[ItemType.WHISPER_FEATHER] = {
    displayName = "Feather",
    sharingDisabled = true,
    image = images.weapons.spears.guards_spear_image,
    sword = {
        damage = 30,
        attackSpeed = 0.4,
        attackRange = 24,
        swingAnimations = {}
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.SUPER_GUITAR] = {
    displayName = "Guitar",
    sharingDisabled = true,
    image = images.kits.melody.abilities.guitar_ability_icon,
    sword = {
        damage = 40,
        attackSpeed = 0.9,
        attackRange = 21,
        applyCooldownOnMiss = true,
        respectAttackSpeedForEffects = true,
        swingAnimations = {}
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.OIL_CONSUMABLE] = {
    displayName = "Oil Blob",
    sharingDisabled = true,
    image = images.kits.oil_man.oil_consumable_image,
    projectileSource = {
        fireDelaySec = 1.5,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.25,
        walkSpeedMultiplier = 0.5,
        projectileType = function() -- projectileType | line: 5012
            return "oil_projectile"
        end,
        ammoItemTypes = { ItemType.OIL_CONSUMABLE }
    }
}
t7[ItemType.STOPWATCH] = {
    displayName = "Stopwatch",
    image = images.items.stopwatch_image,
    consumable = {
        soundOverride = "None",
        disableAnimation = true,
        consumeTime = 1.5
    },
    cooldownId = CooldownId.STOPWATCH
}
INVISIBILITY_POTION = ItemType.GIANT_POTION
BaseItems = {
    displayName = "Giant Potion",
    image = images.items.potions.big_potion_image,
    consumable = {
        consumeTime = 0.8,
        potion = true
    }
}
BaseItems.crafting = {
    recipe = recipes[ItemType.GIANT_POTION]
}
t7[INVISIBILITY_POTION] = BaseItems
INVISIBILITY_POTION = ItemType.SHRINK_POTION
BaseItems = {
    displayName = "Shrink Potion",
    image = images.locker.lobby_gadgets.shrink_potion.lobby_shrink_potion_image,
    consumable = {
        consumeTime = 0.8,
        potion = true
    }
}
BaseItems.crafting = {
    recipe = recipes[ItemType.SHRINK_POTION]
}
t7[INVISIBILITY_POTION] = BaseItems
t7[ItemType.SNOWBALL] = {
    displayName = "Snowball",
    image = images.items.snowball.snowball_ability_icon,
    projectileSource = {
        fireDelaySec = 0.22,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 5068
            return "snowball"
        end,
        ammoItemTypes = { ItemType.SNOWBALL },
        launchSound = { GameSound.SNOWBALL_THROW }
    },
    maxStackSize = {
        amount = 80
    }
}
t7[ItemType.FIRE_MATCH] = {
    displayName = "Fire Match",
    image = images.weapons.fireworks.fire_match_image,
    projectileSource = {
        fireDelaySec = 0.22,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 5085
            return "fire_match"
        end,
        ammoItemTypes = { ItemType.FIRE_MATCH },
        launchSound = { GameSound.SNOWBALL_THROW }
    },
    maxStackSize = {
        amount = 80
    }
}
t7[ItemType.BASEBALL_BAT] = {
    displayName = "Baseball Bat",
    sword = {
        damage = 100,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackSpeed = 6,
        knockbackMultiplier = {
            horizontal = 5
        },
        swingSounds = {}
    }
}
t7[ItemType.FAKE_BED] = {
    displayName = "Fake Bed",
    image = images.items.fake_bed_image,
    block = {
        blastProof = true,
        seeThrough = true,
        disableInventoryPickup = true,
        health = 18,
        breakType = BreakBlockDamageType.WOOD,
        minecraftConversions = {
            {
                blockId = 8023
            }
        }
    }
}
t7[ItemType.TASER] = {
    displayName = "Taser",
    image = images.weapons.glitch.glitch_taser_image,
    sword = {
        damage = 1,
        attackSpeed = 6,
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        },
        swingSounds = {},
        swingAnimations = { AnimationType.PUNCH }
    }
}
t7[ItemType.BIG_WOOD_SWORD] = {
    displayName = "Big Wood Sword",
    image = images.weapons.sword.big_wood_sword_image,
    sword = {
        damage = 20,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN,
        knockbackMultiplier = {
            vertical = 2
        }
    },
    firstPerson = {}
}
t7[ItemType.BLACKHOLE_BOMB] = {
    displayName = "Blackhole",
    image = images.weapons.explosives.blackhole_bomb_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 5155
            return "blackhole_bomb"
        end,
        ammoItemTypes = { ItemType.BLACKHOLE_BOMB },
        launchSound = { GameSound.SWORD_SWING_1 }
    }
}
t7[ItemType.POPUP_CUBE] = {
    displayName = "Popup Tower",
    image = images.weapons.pop_up_box,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 5169
            return "popup_cube"
        end,
        ammoItemTypes = { ItemType.POPUP_CUBE },
        launchSound = { GameSound.SWORD_SWING_1 }
    }
}
t7[ItemType.ROBBERY_BALL] = {
    displayName = "Robbery Ball",
    image = images.weapons.glitch.glitch_robbery_ball_image,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 5183
            return "robbery_ball"
        end,
        ammoItemTypes = { ItemType.ROBBERY_BALL },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.GUIDED_MISSILE] = {
    displayName = "Guided Missile",
    image = images.weapons.rocket.guided_missile_image,
    guidedProjectileSource = {
        guidedProjectile = "guided_missile",
        consumeItem = ItemType.GUIDED_MISSILE
    },
    firstPerson = {
        scale = 0.7
    }
}
t7[ItemType.CHEST] = {
    displayName = "Chest",
    image = images.items.chest_image,
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastProof = true,
        health = 30,
        seeThrough = true,
        breakType = BreakBlockDamageType.WOOD,
        minecraftConversions = {
            {
                blockId = 54
            },
            {
                blockId = 146
            }
        },
        collectionServiceTags = { "chest" }
    }
}
t7[ItemType.PERSONAL_CHEST] = {
    displayName = "Personal Chest",
    image = images.items.og_personal_chest_image,
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastProof = true,
        health = 30,
        seeThrough = true,
        breakType = BreakBlockDamageType.WOOD,
        minecraftConversions = {
            {
                blockId = 130
            }
        },
        collectionServiceTags = { "chest", "personal-chest" }
    }
}
t7[ItemType.OG_PERSONAL_CHEST] = {
    displayName = "Personal Chest",
    image = images.items.og_personal_chest_image,
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastProof = true,
        health = 30,
        seeThrough = true,
        breakType = BreakBlockDamageType.WOOD,
        minecraftConversions = {
            {
                blockId = 130
            }
        },
        collectionServiceTags = { "chest", "personal-chest" }
    }
}
t7[ItemType.LUCKY_BLOCK_ITEM_SMELTER] = {
    displayName = "Smelter",
    image = images.items.chest_image,
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastProof = true,
        health = 30,
        seeThrough = true,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "chest" }
    }
}
t7[ItemType.SQUAD_LAUNCHER] = {
    displayName = "Squad Launcher",
    image = "",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastProof = true,
        health = 30,
        seeThrough = true,
        noSuffocation = true,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "squad-launcher" }
    }
}
t7[ItemType.HANG_GLIDER] = {
    displayName = "Hang Glider",
    image = images.items.hang_glider_image,
    maxStackSize = {
        amount = 1
    },
    firstPerson = {
        scale = 0.7
    }
}
t7[ItemType.ENCHANT_TABLE_GLITCHED] = {
    displayName = "Glitched Enchant Table",
    block = {
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "enchant-table" },
        minecraftConversions = {
            {
                blockId = 8004,
                blockData = 2
            }
        }
    }
}
t7[ItemType.ENCHANT_TABLE] = {
    displayName = "Enchant Table",
    image = BedwarsImageId.ENCHANTING_TABLE,
    block = {
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "enchant-table" },
        minecraftConversions = {
            {
                blockId = 8004
            }
        }
    }
}
t7[ItemType.SNAKE_FOUNTAIN] = {
    displayName = "Snake Shrine",
    block = {
        isImportantBlock = true,
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "SnakeShrine" }
    }
}
t7[ItemType.BROKEN_ENCHANT_TABLE] = {
    displayName = "Broken Enchant Table",
    block = {
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "broken-enchant-table" },
        minecraftConversions = {
            {
                blockId = 8004,
                blockData = 1
            }
        }
    }
}
t7[ItemType.GUMDROP_BOUNCE_PAD] = {
    displayName = "Gumdrop Bounce Pad",
    sharingDisabled = true,
    block = {
        health = 2,
        seeThrough = true,
        disableEnemyInventoryPickup = true,
        maxPlaced = 10,
        noSuffocation = true,
        breakType = BreakBlockDamageType.WOOL,
        collectionServiceTags = { "launch-pad" },
        minecraftConversions = {
            {
                blockId = 8005
            }
        }
    },
    image = images.kits.gingerbread_man.gumdrop_bounce_pad_image
}
t7[ItemType.JUMP_PAD] = {
    displayName = "Jump Pad",
    block = {
        health = 2,
        seeThrough = true,
        disableEnemyInventoryPickup = true,
        breakType = BreakBlockDamageType.WOOL,
        collectionServiceTags = { "launch-pad" },
        minecraftConversions = {
            {
                blockId = 100005
            }
        }
    },
    image = images.items.jump_pad_image
}
PINATA = ItemType.SANTA_BOMB
t8 = {
    displayName = "Santa Strafe",
    sharingDisabled = true
}
t8.description = "Throw to mark a location to drop " .. tostring(SantaUtil.TOTAL_STRAFE_BOMBS) .. " TNT bombs."
t8.projectileSource = {
    fireDelaySec = 0.2,
    maxStrengthChargeSec = 1,
    minStrengthScalar = 0.7692307692307692,
    walkSpeedMultiplier = 0.4,
    projectileType = function() -- projectileType | line: 5373
        return "santa_bomb"
    end,
    ammoItemTypes = { ItemType.SANTA_BOMB },
    launchSound = { GameSound.TELEPEARL_THROW }
}
t8.maxStackSize = {
    amount = 3
}
t8.image = images.kits.santa.santa_bomb_image
t7[PINATA] = t8
t7[ItemType.SANTA_BOMB_SIEGE] = {
    displayName = "Santa Siege",
    description = "Throw to mark a location to drop a Siege TNT bomb.",
    sharingDisabled = true,
    projectileSource = {
        fireDelaySec = 0.2,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.7692307692307692,
        walkSpeedMultiplier = 0.4,
        projectileType = function() -- projectileType | line: 5393
            return "santa_bomb_siege"
        end,
        ammoItemTypes = { ItemType.SANTA_BOMB_SIEGE },
        launchSound = { GameSound.TELEPEARL_THROW }
    },
    maxStackSize = {
        amount = 1
    },
    image = images.kits.santa.santa_bomb_image
}
t7[ItemType.FROSTED_SNOWBALL] = {
    displayName = "Frosted Snowball",
    sharingDisabled = true,
    keepOnDeath = true,
    image = images.items.snowball.snowball_ability_icon,
    keepOnDeathShare = FrostyBalance.KEEP_ON_DEATH_SHARE,
    projectileSource = {
        fireDelaySec = 0.3,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 5416
            return "frosted_snowball"
        end,
        ammoItemTypes = { ItemType.FROSTED_SNOWBALL },
        launchSound = { GameSound.SNOWBALL_THROW }
    }
}
t7[ItemType.VOID_AXE] = {
    displayName = "Void Axe",
    sharingDisabled = true,
    image = images.kits.regent.void_axe_image,
    firstPerson = {
        verticalOffset = -1.2
    }
}
PINATA = ItemType.GOLDEN_BOW
t8 = {
    displayName = "Golden Bow"
}
t9 = {
    fireDelaySec = 0.3,
    maxStrengthChargeSec = 0.5,
    minStrengthScalar = 0.25,
    walkSpeedMultiplier = 0.25
}

function t9.projectileType(p13) -- line: 5437
    -- upvalues: ItemType (copy)
    if p13 == ItemType.IRON_ARROW then
        return "golden_arrow_iron"
    end

    if p13 == ItemType.ARROW then
    end

    return "golden_arrow"
end

t9.ammoItemTypes = {
    ItemType.ARROW,
    ItemType.IRON_ARROW
}
t9.launchSound = { GameSound.NEW_BOW_FIRE }
t9.chargeBeginSound = { GameSound.BOW_DRAW }
t8.projectileSource = t9
t8.image = images.weapons.bow.golden_bow_image
t7[PINATA] = t8
t7[ItemType.THROWING_KNIFE] = {
    displayName = "Throwing Knife",
    image = images.game_modes.murderer.murderer_throwing_knife_image,
    projectileSource = {
        fireDelaySec = 0.8,
        maxStrengthChargeSec = 0.4,
        multiShot = true,
        multiShotCount = 3,
        multiShotDelay = 0.2,
        projectileType = function() -- projectileType | line: 5462
            return "throwing_knife"
        end,
        ammoItemTypes = { ItemType.THROWING_KNIFE },
        launchSound = { GameSound.NEW_BOW_FIRE }
    }
}
t7[ItemType.SCYTHE] = {
    displayName = "Scythe",
    image = images.weapons.scythe.scythe_image,
    sword = {
        damage = 70,
        attackSpeed = 1,
        swingAnimations = { AnimationType.SCYTHE_SWING },
        idleAnimation = AnimationType.SCYTHE_IDLE,
        knockbackMultiplier = {
            horizontal = 1.3,
            vertical = 2
        }
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.SMOKE_BOMB] = {
    displayName = "Smoke Bomb",
    sharingDisabled = true,
    image = images.kits.smoke.smoke_bomb_image,
    consumable = {
        consumeTime = 0.5,
        cancelOnDamage = true
    },
    maxStackSize = {
        amount = 1
    }
}
PINATA = ItemType.SMOKE_BLOCK
t8 = {
    displayName = "Smoke Block",
    sharingDisabled = true,
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    seeThrough = true,
    noSuffocation = true,
    health = 6,
    maxPlaced = 20,
    breakType = BreakBlockDamageType.DIRT
}

function t9.createPlaceAudioPlayers() -- line: 5510
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = { images.kits.smoke.smoke_block_texture }
}
t9.collectionServiceTags = { "smoke_block" }
t9.minecraftConversions = {
    {
        blockId = 8006
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.DUCK_SPAWN_EGG] = {
    displayName = "Duck Egg",
    image = images.items.duck_spawn_egg_image,
    consumable = {
        consumeTime = 3.5,
        cancelOnDamage = true,
        disableAnimation = true,
        soundOverride = "None"
    }
}
t7[ItemType.JUGGERNAUT_CRATE] = {
    displayName = "Juggernaut Crate",
    block = {
        health = 20,
        breakType = BreakBlockDamageType.STONE,
        collectionServiceTags = { "juggernaut-crate" },
        minecraftConversions = {
            {
                blockId = 8007
            }
        }
    }
}
t7[ItemType.HEAT_SEEKING_ROCK] = {
    displayName = "Heat Seeking Rock",
    image = images.weapons.lasso.lasso_heavy,
    guidedProjectileSource = {
        guidedProjectile = "heat_seeking_rock",
        consumeItem = ItemType.HEAT_SEEKING_ROCK
    },
    firstPerson = {
        scale = 0.7
    }
}
t7[ItemType.BATTLE_AXE] = {
    displayName = "Battle Axe",
    image = images.weapons.battle_axe_image,
    sword = {
        damage = 50,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackSpeed = 2,
        knockbackMultiplier = {
            horizontal = 2
        },
        attackRange = 7 * BLOCK_SIZE,
        cooldown = {
            cooldownBar = {
                color = Color3.fromRGB(242, 207, 10)
            }
        },
        swingSounds = {}
    }
}
t7[ItemType.MASS_HAMMER] = {
    displayName = "Mass Hammer",
    image = images.weapons.hammers.mass_hammer_image,
    sword = {
        damage = 35,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackSpeed = 1.5,
        knockbackMultiplier = {
            horizontal = 1.2,
            vertical = 1.2
        },
        attackRange = 5 * BLOCK_SIZE,
        cooldown = {
            cooldownBar = {
                color = Color3.fromRGB(161, 97, 15)
            }
        },
        swingSounds = {}
    }
}
t7[ItemType.TWIRLBLADE] = {
    displayName = "Twirlblade",
    image = images.weapons.sword.twirlblade_image,
    sword = {
        damage = 50,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackSpeed = 1,
        knockbackMultiplier = {
            horizontal = 1.1
        },
        attackRange = 6 * BLOCK_SIZE,
        cooldown = {
            cooldownBar = {
                color = Color3.fromRGB(179, 5, 5)
            }
        },
        swingAnimations = {
            AnimationType.TWIRLBLADE_ATTACK_1,
            AnimationType.TWIRLBLADE_ATTACK_2
        },
        firstPersonSwingAnimations = {
            AnimationType.FP_TWIRLBLADE_ATTACK_1,
            AnimationType.FP_TWIRLBLADE_ATTACK_2
        },
        swingSounds = {}
    }
}
t7[ItemType.FORCEFIELD_POTION] = {
    displayName = "Forcefield Potion",
    image = images.items.potions.forcefield_potion_image,
    consumable = {
        consumeTime = 1.5,
        cancelOnDamage = true
    }
}
INVISIBILITY_POTION = ItemType.TIME_BOMB_POTION
BaseItems = {
    displayName = "Time Bomb Potion",
    image = images.items.potions.time_bomb_potion_image,
    consumable = {
        consumeTime = 0.6,
        potion = true
    }
}
BaseItems.crafting = {
    recipe = recipes[ItemType.TIME_BOMB_POTION]
}
t7[INVISIBILITY_POTION] = BaseItems
PINATA = ItemType.STONE_PLAYER_BLOCK
t8 = {
    displayName = "Stone Player Block",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    disableInventoryPickup = true,
    seeThrough = true,
    health = 6,
    breakType = BreakBlockDamageType.DIRT
}

function t9.createPlaceAudioPlayers() -- line: 5651
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = { images.kits.smoke.smoke_block_texture }
}
t9.minecraftConversions = {
    {
        blockId = 8008
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.MINER_PICKAXE] = {
    displayName = "Miner Pickaxe",
    sharingDisabled = true,
    breakBlock = {
        [BreakBlockDamageType.STONE] = 30
    },
    firstPerson = {
        verticalOffset = -0.8
    }
}
t7[ItemType.PAINT_SHOTGUN] = {
    displayName = "Paint Blaster",
    image = images.items.paint_shotgun_image,
    firstPerson = {
        holdAnimation = AnimationType.FP_PAINT_SHOTGUN_IDLE
    }
}
t7[ItemType.CARROT_CANNON] = {
    displayName = "Carrot Cannon",
    image = images.weapons.carrot_cannon_image,
    firstPerson = {
        holdAnimation = AnimationType.FP_CARROT_CANNON_IDLE
    },
    thirdPerson = {
        holdAnimation = AnimationType.CARROT_CANNON_IDLE
    },
    projectileSource = {
        activeReload = true,
        multiShot = true,
        multiShotCount = 4,
        multiShotDelay = 0.1,
        walkSpeedMultiplier = 0.6,
        projectileType = function(_) -- projectileType | line: 5691
            return "carrot_rocket"
        end,
        ammoItemTypes = { ItemType.CARROT_ROCKET },
        fireDelaySec = CarrotCannonConstants.COOLDOWN,
        launchSound = { GameSound.CARROT_LAUNCHER_FIRE },
        launchSoundConfig = {
            pitch = NumberRange.new(0.95, 1.05)
        },
        firstPerson = {
            fireAnimation = AnimationType.FP_CARROT_CANNON_SHOOT
        },
        thirdPerson = {
            fireAnimation = AnimationType.CARROT_CANNON_SHOOT
        },
        launchScreenShake = {
            config = {
                magnitude = 0.07,
                duration = 0.15,
                cycles = 2
            }
        }
    }
}
t7[ItemType.CARROT_ROCKET] = {
    displayName = "Carrot Rocket",
    hotbarFillRight = true,
    image = images.items.carrots.carrot_rocket_image
}
t7[ItemType.BOBA_BLASTER] = {
    displayName = "Boba Blaster",
    image = images.weapons.boba_blaster_image,
    projectileSource = {
        fireDelaySec = 0.3,
        activeReload = true,
        walkSpeedMultiplier = 0.4,
        maxStrengthChargeSec = 0.6,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function(_) -- projectileType | line: 5729
            return "boba_pearl"
        end,
        ammoItemTypes = { ItemType.BOBA_PEARL },
        launchSound = { GameSound.BOBA_SHOOT },
        thirdPerson = {
            fireAnimation = AnimationType.BOBA_BLASTER_FIRE
        }
    },
    thirdPerson = {
        holdAnimation = AnimationType.BOBA_BLASTER_IDLE
    }
}
t7[ItemType.BOBA_PEARL] = {
    displayName = "Boba Pearl",
    description = "Ammo for the Boba Blaster.",
    hotbarFillRight = true,
    image = images.items.boba_pearl_image
}
t7[ItemType.DETONATED_BOMB] = {
    displayName = "Remote Explosive",
    description = "it explodes",
    hotbarFillRight = true,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 5758
            return "detonated_bomb"
        end,
        ammoItemTypes = { ItemType.DETONATED_BOMB },
        launchSound = { GameSound.SNOWBALL_THROW }
    },
    image = images.weapons.explosives.detonated_bomb_image
}
t7[ItemType.BOMB_CONTROLLER] = {
    displayName = "bomb controller",
    description = "don't press the red button",
    image = images.items.bomb_controller_image
}
PINATA = ItemType.VENDING_MACHINE
t8 = {
    displayName = "Vending Machine"
}
t9 = {
    seeThrough = true,
    health = 20,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 5778
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "VendingMachine" }
t9.minecraftConversions = {
    {
        blockId = 8009
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.CROOK] = {
    displayName = "Crook"
}
t7[ItemType.TURTLE_SHELL] = {
    displayName = "Turtle Shell",
    image = images.items.backpacks.turtle_backpack_image,
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.WILD_FLOWER] = {
    displayName = "Flower",
    description = "Alchemist crafting material.",
    image = images.kits.alchemist.wild_flower_image
}
t7[ItemType.THORNS] = {
    displayName = "Thorns",
    description = "Alchemist crafting material.",
    image = images.kits.alchemist.thorns_image
}
t7[ItemType.MUSHROOMS] = {
    displayName = "Mushrooms",
    description = "Alchemist crafting material.",
    image = images.kits.alchemist.mushrooms_image
}
t7[ItemType.FRYING_PAN] = {
    displayName = "Frying Pan",
    description = "Charge weapon to increase damage and knockback.",
    image = images.weapons.frying_pan_image,
    sword = {
        damage = 18,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN,
        knockbackMultiplier = {
            horizontal = 1
        },
        chargedAttack = {
            maxChargeTimeSec = 1,
            bonusDamage = 4,
            bonusKnockback = {
                horizontal = 0.5,
                vertical = 0.5
            }
        }
    },
    firstPerson = {
        scale = 0.8
    }
}
t7[ItemType.JUGGERNAUT_RAGE_BLADE] = {
    displayName = "Jugg Rage Blade",
    description = "Only the worthy shall wield this blade.",
    image = images.game_modes.juggernaut.juggernaut_rage_blade_image,
    sword = {
        damage = 35,
        applyCooldownOnMiss = true,
        attackSpeed = JuggernautUtil.JUGGERNAUT_SWORD_COOLDOWN,
        swingAnimations = {},
        attackRange = 5 * BLOCK_SIZE,
        knockbackMultiplier = {
            vertical = 1.2,
            horizontal = 1.4
        }
    }
}
PINATA = ItemType.HEAVENLY_SWORD
t8 = {
    displayName = "Light Sword",
    sharingDisabled = true,
    image = images.kits.lumen.heavenly_sword_image,
    sword = {
        damage = 47,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN,
        knockbackMultiplier = {
            horizontal = 1
        },
        chargedAttack = {
            maxChargeTimeSec = LumenBalance.MAX_CHARGE_TIME,
            walkSpeedModifier = {
                multiplier = 0.85,
                delay = 0.25
            },
            minChargeTimeSec = LumenBalance.MIN_CHARGE_TIME,
            chargedSwingAnimations = { AnimationType.HEAVENLY_SWORD_SWING },
            firstPersonChargedSwingAnimations = { AnimationType.FP_HEAVENLY_SWORD_SWING }
        }
    }
}
t9 = {
    fireDelaySec = 0.3
}

function t9.projectileType(p16) -- line: 5875
    -- upvalues: ItemType (copy)
    if p16 == ItemType.HEAVENLY_SWORD then
        return "sword_wave1"
    end

    if p16 == ItemType.FESTIVE_SWORD_WAVE then
        return "festive_sword_wave"
    end

    if p16 == ItemType.FESTIVE_SWORD_WAVE1 then
        return "festive_sword_wave1"
    end

    return "sword_wave"
end

t8.projectileSource = t9
t8.firstPerson = {
    scale = 0.8
}
t7[PINATA] = t8
t7[ItemType.FESTIVE_SWORD_WAVE] = {
    displayName = "Festive Sword Wave"
}
t7[ItemType.FESTIVE_SWORD_WAVE1] = {
    displayName = "Festive Sword Wave1"
}
t7[ItemType.INFERNAL_SABER] = {
    displayName = "Infernal Saber",
    sharingDisabled = true,
    image = images.kits.ember.infernal_saber_image,
    sword = {
        damage = 42,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN,
        chargedAttack = {
            maxChargeTimeSec = 1,
            minChargeTimeSec = 1,
            attackCooldown = 0.5,
            walkSpeedModifier = {
                multiplier = 1
            }
        },
        knockbackMultiplier = {
            horizontal = 0.5
        }
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.BEAR_CLAWS] = {
    displayName = "Bear Claw",
    image = images.weapons.bear_claws_image,
    sword = {
        damage = 45,
        attackSpeed = 0.8,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        swingSounds = { GameSound.BEAR_CLAWS_SWIPE },
        swingAnimations = { AnimationType.BEAR_CLAWS_SWIPE },
        firstPersonSwingAnimations = { AnimationType.BEAR_CLAWS_SWIPE },
        knockbackMultiplier = {
            horizontal = 0.1
        },
        chargedAttack = {
            maxChargeTimeSec = 1,
            bonusDamage = 15,
            ignoreEffectsOnFullyCharged = true,
            bonusKnockback = {
                horizontal = 0.1,
                vertical = 0.1
            }
        }
    },
    firstPerson = {
        scale = 0.8
    }
}
t7[ItemType.BIG_HEAD_POTION] = {
    displayName = "Big Head Potion",
    description = "Consume potion to grow yourself a bigger head.",
    image = images.items.potions.big_head_potion_image,
    consumable = {
        consumeTime = 0.8,
        potion = true
    }
}
t7[ItemType.BEDROCK] = {
    displayName = "Bedrock",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        health = 10,
        blastProof = true,
        breakableOnlyByHosts = true,
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 7
            }
        }
    }
}
t7[ItemType.BARRIER] = {
    displayName = "Barrier",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        seeThrough = true,
        health = 1,
        blastProof = true,
        breakableOnlyByHosts = true,
        collectionServiceTags = { "BARRIER_BLOCK" },
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 166
            }
        }
    }
}
PINATA = ItemType.INVISIBLE_LANDMINE
t8 = {
    displayName = "Invisible Landmine",
    image = images.items.invisible_landmine_image
}
t9 = {
    health = 25,
    seeThrough = true,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    maxPlaced = 6,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 5998
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "invisible-landmine" }
t9.minecraftConversions = {
    {
        blockId = 8011
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.INFERNAL_SHIELD] = {
    displayName = "Infernal Shield",
    description = "Deflect incoming projectiles while shield is raised.",
    sharingDisabled = true,
    image = images.kits.shielder.abilities.shield_ability_icon,
    firstPerson = {
        scale = 0.8
    }
}
t7[ItemType.SURF_BOARD] = {
    displayName = "Surf Board",
    description = "Has a chance to block water damage.",
    sharingDisabled = true,
    image = images.kits.shielder.abilities.shield_ability_icon,
    firstPerson = {
        scale = 0.8,
        holdAnimation = AnimationType.FP_SHIELD_USE
    },
    thirdPerson = {
        holdAnimation = AnimationType.KNIGHT_SHIELD_RAISE_SHIELD
    }
}
t7[ItemType.ROCKET_BELT] = {
    displayName = "Rocket Belt",
    description = "The moment you doubt whether you can fly, you cease forever to be able to do it.",
    image = images.weapons.rocket.rocket_belt_image,
    maxStackSize = {
        amount = 1
    },
    backpack = {
        cooldown = 10
    }
}
t7[ItemType.TURTLE_BACKPACK] = {
    displayName = "Turtle Shell",
    image = images.items.backpacks.turtle_backpack_image,
    maxStackSize = {
        amount = 1
    },
    backpack = {
        activeAbility = false
    }
}
t7[ItemType.SPIKE_SHELL_BACKPACK] = {
    displayName = "Spike Shell",
    description = "Take reduced damage based on the direction of the attack and reflect that damage back to the enemy.",
    image = images.items.backpacks.spike_shell_backpack_image,
    maxStackSize = {
        amount = 1
    },
    backpack = {
        activeAbility = false
    }
}
t7[ItemType.WATER_BACKPACK] = {
    displayName = "Water Tank Backpack",
    description = "Increase water capacity by 50.",
    image = images.items.backpacks.water_backpack_image,
    maxStackSize = {
        amount = 1
    },
    backpack = {
        activeAbility = false
    }
}
t7[ItemType.PORTABLE_VENDING_MACHINE] = {
    displayName = "Portable Vending Machine",
    description = "Visit the Shop anywhere and unlock the Blind-Box in the Shop. Purchasing an item will put the vending machine on cooldown.",
    image = images.items.vending_machine.portable_vending_machine_image,
    maxStackSize = {
        amount = 1
    },
    backpack = {
        activeAbility = true
    }
}
t7[ItemType.HEALING_BACKPACK] = {
    displayName = "First Aid Kit",
    description = "Gradually heal you and nearby teammates over 10 seconds.",
    image = images.items.backpacks.healing_backpack_image,
    maxStackSize = {
        amount = 1
    },
    backpack = {
        activeAbility = false
    }
}
t7[ItemType.METAL_DETECTOR] = {
    displayName = "Metal Detector",
    sharingDisabled = true,
    image = images.kits.metal_detector.metal_detector_image
}
t7[ItemType.MAGMA_BLOCK] = {
    displayName = "Magma Block",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        health = 10,
        blastProof = true,
        breakableOnlyByHosts = true,
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            emissiveTextureBrightness = 2,
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 213
            }
        },
        pointLight = {
            Brightness = 4,
            Shadows = true,
            Range = 8,
            Color = Color3.fromRGB(255, 130, 130)
        },
        collectionServiceTags = { "MagmaBlock" }
    }
}
t7[ItemType.DRONE] = {
    displayName = "Drone",
    sharingDisabled = true,
    image = BedwarsImageId.CYBER_DRONE_RENDER,
    maxStackSize = {
        amount = 1
    },
    guidedProjectileSource = {
        guidedProjectile = "drone"
    }
}
t7[ItemType.GRAPPLING_HOOK] = {
    displayName = "Grapple Hook",
    description = "Launch, grapple, and pull yourself along for fast travel.",
    image = images.weapons.grappling_hook_image,
    projectileSource = {
        fireDelaySec = 1,
        waitForHit = true,
        projectileType = function(_) -- projectileType | line: 6144
            return "grappling_hook_projectile"
        end,
        launchSound = { GameSound.GRAPPLING_HOOK_FIRE },
        thirdPerson = {
            fireAnimation = AnimationType.TORNADO_LAUNCHER_SHOOT,
            aimAnimation = AnimationType.TORNADO_LAUNCHER_HOLD
        },
        blockingStatusEffects = { StatusEffectType.GROUNDED }
    }
}
t7[ItemType.HELICOPTER_DEPLOY] = {
    displayName = "Minicopter",
    image = images.items.deployables.helicopter_deploy_image,
    consumable = {
        consumeTime = 3,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.UFO_DEPLOY] = {
    displayName = "UFO",
    image = images.items.deployables.ufo_deploy_image,
    consumable = {
        consumeTime = 3,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.ATTACK_HELICOPTER_DEPLOY] = {
    displayName = "Attack Minicopter",
    description = "Weaponized flying death machine.",
    image = images.items.deployables.attack_helicopter_deploy_image,
    consumable = {
        consumeTime = 3,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.SLEIGH_DEPLOY] = {
    displayName = "Sleigh",
    image = images.items.deployables.sleigh_deploy_image,
    consumable = {
        consumeTime = 3,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.PLAYER_VACUUM] = {
    displayName = "Vacuum",
    image = images.items.player_vacuum_image
}
t7[ItemType.DINO_DEPLOY] = {
    displayName = "Dino",
    sharingDisabled = true,
    image = images.kits.dino_tamer.dino_deploy_image,
    consumable = {
        consumeTime = 2,
        soundOverride = "None",
        disableAnimation = true,
        keepOnConsume = true
    },
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.VITALITY_STAR] = {
    displayName = "Vitality Star",
    description = "Consume to gain a health buff for yourself and nearby teammates!",
    sharingDisabled = true,
    consumable = {
        consumeTime = 1,
        soundOverride = "None",
        animationOverride = AnimationType.STAR_ITEM_CONSUME
    },
    image = images.items.vitality_star_image
}
t7[ItemType.CRIT_STAR] = {
    displayName = "Crit Star",
    description = "Consume to gain a crit rate buff for yourself and nearby teammates!",
    sharingDisabled = true,
    consumable = {
        consumeTime = 1,
        soundOverride = "None",
        animationOverride = AnimationType.STAR_ITEM_CONSUME
    },
    image = images.items.crit_star_image
}
PINATA = ItemType.VOID_PORTAL
t8 = {
    displayName = "Void Portal"
}
t9 = {
    seeThrough = true,
    health = 20,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 6238
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "VoidPortal" }
t9.minecraftConversions = {
    {
        blockId = 8010
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.TEAM_DOOR
t8 = {
    displayName = "Team Door",
    image = images.items.team_door_image
}
t9 = {
    seeThrough = true,
    health = 20,
    saveCustomMapBlockData = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 6254
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "CanNoclip", "TeamDoor" }
t9.minecraftConversions = {
    {
        blockId = 12004
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.VOID_TURRET
t8 = {
    displayName = "Void Turret",
    image = images.items.turrets.void_turret_image
}
t9 = {
    seeThrough = true,
    health = 25,
    blastResistance = 4,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 6271
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = {
    "Turret",
    TurretId.VOID_TURRET
}
t9.minecraftConversions = {
    {
        blockId = 8011
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SPIKE_TRAP
t8 = {
    displayName = "Spike Trap",
    image = images.items.spike_trap_image
}
t9 = {
    seeThrough = true,
    health = 20,
    maxPlaced = 14,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 6290
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "spike_trap" }
t9.minecraftConversions = {
    {
        blockId = 12003
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.AUTO_TURRET
t8 = {
    displayName = "Auto Turret",
    image = images.kits.vulcan.auto_turret_image
}
t9 = {
    maxPlaced = 10,
    seeThrough = true,
    health = 25,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    blastResistance = 4,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 6308
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = {
    "Turret",
    TurretId.VOID_TURRET,
    TurretId.AUTO_TURRET
}
t9.projectileSource = {
    fireDelaySec = 0.3,
    projectileType = function() -- projectileType | line: 6318
        return "autoTurretBullet"
    end,
    launchSound = { GameSound.NEW_BOW_FIRE },
    relativeOverride = {
        relX = 0,
        relY = 0,
        relZ = 0
    }
}
t9.minecraftConversions = {
    {
        blockId = 12002
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SHOCK_WAVE_TURRET
t8 = {
    displayName = "Shock Wave Turret",
    image = images.items.turrets.shock_wave_turret_image
}
t9 = {
    seeThrough = true,
    health = 18,
    disableInventoryPickup = true,
    maxPlaced = 2,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 6339
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "shock-wave-turret" }
t9.minecraftConversions = {
    {
        blockId = 12001
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.VOID_TURRET_TABLET] = {
    displayName = "Void Turret Tablet",
    hotbarFillRight = true,
    keepOnDeath = true,
    image = images.items.turrets.void_turret_tablet_image
}
PINATA = ItemType.HUGE_LUCKY_BLOCK
t8 = {
    displayName = "Huge Lucky Block"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 150,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 6362
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.LUCKY_BLOCK_BREAK)
end

t9.luckyBlock = {
    timeBetweenDropsSec = 0.5,
    drops = {
        {
            luckMultiplier = 1
        },
        {
            luckMultiplier = 1
        },
        {
            luckMultiplier = 2
        },
        {
            luckMultiplier = 2
        },
        {
            luckMultiplier = 4
        }
    },
    allowedRarity = {
        LuckyBlockRarity.UNCOMMON,
        LuckyBlockRarity.RARE,
        LuckyBlockRarity.EPIC,
        LuckyBlockRarity.LEGENDARY
    },
    allowedPolarity = {
        LuckyBlockPolarity.NEUTRAL,
        LuckyBlockPolarity.POSITIVE
    }
}
t9.minecraftConversions = {
    {
        blockId = 9010
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.STICKY_FIREWORK] = {
    displayName = "Sticky Firework",
    description = "Throw at players to launch them into the sky",
    image = images.weapons.fireworks.sticky_firework_image,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 6394
            return "sticky_firework"
        end,
        ammoItemTypes = { ItemType.STICKY_FIREWORK },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.DIZZY_TOAD] = {
    displayName = "Dizzy Toad",
    description = "Throw at players to make them dizzy",
    image = images.weapons.dizzy_image,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 6412
            return "dizzy_toad"
        end,
        ammoItemTypes = { ItemType.DIZZY_TOAD },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.TOY_HAMMER] = {
    displayName = "Toy Hammer",
    description = "Hit players for huge knockback",
    sword = {
        damage = 10,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN,
        knockbackMultiplier = {
            horizontal = 2.5
        },
        hitSound = GameSound.TOY_HAMMER_HIT
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    image = images.weapons.hammers.toy_hammer_image
}
t7[ItemType.SMALL_BUSH] = {
    displayName = "Small Bush",
    block = {
        unbreakable = true,
        seeThrough = true,
        canReplace = true,
        ignoreProjectileCollision = true,
        ignoreSwordRaycast = true,
        ignoreAbilityRaycast = true,
        ignorePathfind = true,
        breakType = BreakBlockDamageType.DIRT,
        minecraftConversions = {
            {
                blockId = 31,
                blockData = 1
            },
            {
                blockId = 175,
                blockData = 2
            }
        }
    }
}
t7[ItemType.LARGE_BUSH] = {
    displayName = "Large Bush",
    block = {
        unbreakable = true,
        seeThrough = true,
        canReplace = true,
        ignoreProjectileCollision = true,
        ignoreSwordRaycast = true,
        ignoreAbilityRaycast = true,
        ignorePathfind = true,
        breakType = BreakBlockDamageType.DIRT,
        minecraftConversions = {
            {
                blockId = 12000,
                blockData = 2
            }
        }
    }
}
t7[ItemType.FLOWER_PURPLE] = {
    displayName = "Purple Flower",
    block = {
        unbreakable = true,
        seeThrough = true,
        canReplace = true,
        ignoreProjectileCollision = true,
        ignoreSwordRaycast = true,
        ignoreAbilityRaycast = true,
        ignorePathfind = true,
        breakType = BreakBlockDamageType.DIRT,
        minecraftConversions = {
            {
                blockId = 37
            }
        }
    }
}
t7[ItemType.BROKEN_SNOW_CONE_MACHINE] = {
    displayName = "Broken Snow Cone Machine",
    block = {
        seeThrough = true,
        noSuffocation = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 12010
            }
        },
        collectionServiceTags = { "BrokenSnowConeMachine" }
    }
}
t7[ItemType.SNOW_CONE_MACHINE] = {
    displayName = "Snow Cone Machine",
    block = {
        seeThrough = true,
        noSuffocation = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 12010,
                blockData = 2
            }
        },
        collectionServiceTags = { "SnowConeMachine" }
    }
}
t7[ItemType.WATER_TANK] = {
    displayName = "Water Tank",
    block = {
        seeThrough = true,
        noSuffocation = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 12010,
                blockData = 2
            }
        },
        collectionServiceTags = { "WaterTank" }
    }
}
t7[ItemType.SNOW_CONE] = {
    displayName = "Snow Cone",
    description = "Consume for 1 Snow Cone stack!",
    image = images.items.snow_cone_image,
    consumable = {
        consumeTime = 0.5,
        statusEffect = {
            incrementStacks = 1,
            statusEffectType = StatusEffectType.SNOW_CONE
        }
    }
}
t7[ItemType.LUCKY_SNOW_CONE] = {
    displayName = "Lucky Snow Cone",
    description = "Worth five Snow Cone stacks!",
    image = images.items.lucky_snow_cone_image,
    consumable = {
        consumeTime = 0.5,
        statusEffect = {
            incrementStacks = 5,
            statusEffectType = StatusEffectType.SNOW_CONE
        }
    }
}
t7[ItemType.TENNIS_RACKET] = {
    displayName = "Tennis Racket",
    description = "Used to hit explosive tennis balls.",
    sharingDisabled = true,
    image = images.weapons.tennis_racket_image,
    projectileSource = {
        fireDelaySec = 0.4,
        activeReload = true,
        walkSpeedMultiplier = 0.4,
        maxStrengthChargeSec = 0.65,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function(_) -- projectileType | line: 6562
            return "tennis_ball"
        end,
        ammoItemTypes = { ItemType.TENNIS_BALL },
        launchSound = {
            GameSound.TENNIS_BALL_HIT_1,
            GameSound.TENNIS_BALL_HIT_2
        },
        launchScreenShake = {
            config = {
                magnitude = 0.04,
                duration = 0.11,
                cycles = 1
            }
        },
        firstPerson = {
            fireAnimation = AnimationType.TENNIS_RACKET_HIT
        },
        thirdPerson = {
            fireAnimation = AnimationType.TENNIS_RACKET_HIT
        }
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -2,
        holdAnimation = AnimationType.TENNIS_RACKET_IDLE
    },
    thirdPerson = {
        holdAnimation = AnimationType.TENNIS_RACKET_IDLE
    },
    maxStackSize = {
        amount = 10
    }
}
t7[ItemType.TENNIS_BALL] = {
    displayName = "Exploding Tennis Ball",
    description = "Explosive ammo for the tennis racket.",
    hotbarFillRight = true,
    sharingDisabled = true,
    image = images.items.tennis_ball_image
}
t7[ItemType.VOLLEY_ARROW] = {
    displayName = "Volley Arrow",
    image = images.weapons.arrow.arrow_image
}
t7[ItemType.CANNON_BALL] = {
    displayName = "Cannon Ball",
    maxStackSize = {
        amount = 2
    }
}
t7[ItemType.BLUNDERBUSS] = {
    displayName = "Blunderbuss",
    image = images.weapons.blunderbuss_image,
    projectileSource = {
        fireDelaySec = 0.7,
        projectileType = function() -- projectileType | line: 6621
            return "blunderbuss_bullet"
        end,
        launchSound = { GameSound.BLUNDERBUSS_SHOOT }
    }
}
t7[ItemType.BLUNDERBUSS_BULLET] = {
    displayName = "Blunderbuss Bullet",
    removeFromCustoms = true
}
t7[ItemType.GLITCH_SNOWBALL] = {
    displayName = "Snowball?",
    glitched = true,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    image = images.items.snowball.snowball_ability_icon,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 6637
            return "glitch_snowball"
        end,
        ammoItemTypes = { ItemType.GLITCH_SNOWBALL },
        launchSound = { GameSound.SNOWBALL_THROW }
    }
}
t7[ItemType.GLITCH_WOOD_BOW] = {
    displayName = "Bow?",
    glitched = true,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    projectileSource = {
        fireDelaySec = 1.1,
        maxStrengthChargeSec = 0.65,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.35,
        projectileType = function(_) -- projectileType | line: 6652
            return "glitch_arrow"
        end,
        ammoItemTypes = {
            ItemType.FIREWORK_ARROW,
            ItemType.ARROW,
            ItemType.VOLLEY_ARROW,
            ItemType.TNT
        },
        launchSound = { GameSound.NEW_BOW_FIRE },
        chargeBeginSound = { GameSound.BOW_DRAW },
        thirdPerson = {
            aimAnimation = AnimationType.BOW_AIM,
            fireAnimation = AnimationType.BOW_FIRE,
            drawAnimation = AnimationType.BOW_DRAW
        }
    },
    image = images.weapons.bow.feather_bow_image
}
t7[ItemType.GLITCH_POPUP_CUBE] = {
    displayName = "Popup Tower?",
    glitched = true,
    image = images.weapons.pop_up_box,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 6676
            return "glitch_popup_cube"
        end,
        ammoItemTypes = { ItemType.GLITCH_POPUP_CUBE },
        launchSound = { GameSound.SWORD_SWING_1 }
    }
}
t7[ItemType.GLITCH_ROBBERY_BALL] = {
    displayName = "Robbery Ball?",
    glitched = true,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    image = images.weapons.glitch.glitch_robbery_ball_image,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 6692
            return "glitch_robbery_ball"
        end,
        ammoItemTypes = { ItemType.GLITCH_ROBBERY_BALL },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.GLITCH_THROWABLE_BRIDGE] = {
    displayName = "Portable Bridge?",
    glitched = true,
    image = images.weapons.glitch.glitch_throwable_bridge_image,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 6711
            return "glitch_throwable_bridge"
        end,
        ammoItemTypes = { ItemType.GLITCH_THROWABLE_BRIDGE },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.GLITCH_APPLE] = {
    displayName = "Apple?",
    glitched = true,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    image = images.kits.baker.apple_image,
    consumable = {
        consumeTime = 0.8,
        potion = true
    },
    maxStackSize = {
        amount = 4
    }
}
t7[ItemType.GLITCH_BIG_SHIELD] = {
    displayName = "Big Shield?",
    glitched = true,
    image = images.items.shields.big_shield_image,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    consumable = {
        consumeTime = 1.8
    }
}
t7[ItemType.GLITCH_TASER] = {
    displayName = "Taser?",
    glitched = true,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    image = images.weapons.glitch.glitch_taser_image,
    sword = {
        damage = 1,
        attackSpeed = 6,
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        },
        swingSounds = {},
        swingAnimations = { AnimationType.PUNCH }
    }
}
t7[ItemType.GLITCH_GRENADE_LAUNCHER] = {
    displayName = "Rocket Launcher?",
    glitched = true,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    image = images.weapons.glitch.glitch_grenade_launcher_image,
    projectileSource = {
        fireDelaySec = 2.2,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        activeReload = true,
        projectileType = function() -- projectileType | line: 6768
            return "glitch_stun_grenade"
        end,
        ammoItemTypes = { ItemType.GLITCH_STUN_GRENADE },
        launchSound = { GameSound.CARROT_LAUNCHER_FIRE },
        thirdPerson = {
            fireAnimation = AnimationType.ROCKET_LAUNCHER_SHOT,
            aimAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
        }
    }
}
t7[ItemType.GLITCH_STUN_GRENADE] = {
    displayName = "Stun Grenade?",
    glitched = true,
    hotbarFillRight = true,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    image = images.weapons.glitch.glitch_stun_grenade_image
}
t7[ItemType.GLITCH_GUITAR] = {
    displayName = "Guitar?",
    glitched = true,
    cooldownId = CooldownId.MELODY,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    image = images.weapons.glitch.glitch_guitar_image
}
t7[ItemType.GLITCH_INFERNAL_SHIELD] = {
    displayName = "Infernal Shield?",
    glitched = true,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    image = images.kits.shielder.abilities.shield_ability_icon,
    firstPerson = {
        scale = 0.8
    }
}
PINATA = ItemType.GLITCHED_LUCKY_BLOCK
t8 = {
    displayName = "Glitched Lucky Block",
    glitched = true,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 17,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 6812
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.LUCKY_BLOCK_BREAK)
end

t9.collectionServiceTags = { "GlitchedLuckyBlock" }
t9.greedyMesh = {
    textures = {}
}
t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 2
        }
    },
    categories = { LuckyBlockCategory.GLITCH }
}
t9.minecraftConversions = {
    {
        blockId = 12014
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.GLITCH_WOOD_SWORD] = {
    displayName = "Wood Sword?",
    glitched = true,
    image = images.weapons.sword.big_wood_sword_image,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    sword = {
        damage = 42,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.TRUMPET] = {
    displayName = "Trumpet",
    description = "Make some noise!",
    image = images.weapons.glitch.glitch_trumpet_image,
    thirdPerson = {
        holdAnimation = AnimationType.BOBA_BLASTER_IDLE
    }
}
t7[ItemType.GLITCH_TRUMPET] = {
    displayName = "Trumpet?",
    description = "Make some noise!",
    glitched = true,
    image = images.weapons.glitch.glitch_trumpet_image,
    pickUpOverlaySound = GameSound.GLITCH_OVERLAY,
    thirdPerson = {
        holdAnimation = AnimationType.BOBA_BLASTER_IDLE
    }
}
t7[ItemType.PARTY_POPPER] = {
    displayName = "Party Popper",
    description = "Time to party!",
    image = images.ui.party.party_popper_image,
    thirdPerson = {
        holdAnimation = AnimationType.PARTY_POPPER_HOLD
    }
}
t7[ItemType.GLITCH_TACTICAL_CROSSBOW] = {
    displayName = "Tactical Crossbow?",
    sharingDisabled = true,
    glitched = true,
    projectileSource = {
        walkSpeedMultiplier = 0.35,
        multiShot = true,
        multiShotCount = 3,
        projectileType = function(_) -- projectileType | line: 6877
            return "glitch_tactical_arrow"
        end,
        ammoItemTypes = {
            ItemType.FIREWORK_ARROW,
            ItemType.ARROW
        },
        fireDelaySec = BaseWeaponBalance.CROSSBOW_FIRE_DELAY,
        launchSound = { GameSound.NEW_BOW_FIRE },
        reload = {
            reloadSound = { GameSound.CROSSBOW_RELOAD }
        },
        firstPerson = {
            aimAnimation = AnimationType.FP_CROSSBOW_AIM,
            fireAnimation = AnimationType.FP_CROSSBOW_FIRE
        },
        thirdPerson = {
            aimAnimation = AnimationType.CROSSBOW_AIM,
            fireAnimation = AnimationType.CROSSBOW_FIRE
        }
    },
    image = images.kits.archer.glitch_tactical_crossbow_image
}
t7[ItemType.GLITCH_VOID_SWORD] = {
    displayName = "Void Sword?",
    glitched = true,
    sword = {
        damage = 25,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    image = images.weapons.glitch.glitch_void_sword_image
}
t7[ItemType.MAGE_SPELLBOOK] = {
    displayName = "Mage Spellbook",
    description = "Cast powerful spells at your enemies!",
    sharingDisabled = true,
    keepOnDeath = true,
    image = images.kits.mage.mage_spellbook_image,
    multiProjectileSource = {
        mage_spell_base = {
            fireDelaySec = 0.7,
            projectileType = function() -- projectileType | line: 6922
                return "mage_spell_base"
            end,
            launchSound = {
                GameSound.WHIM_CAST_BASE_1,
                GameSound.WHIM_CAST_BASE_2,
                GameSound.WHIM_CAST_BASE_3
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            }
        },
        mage_spell_fire = {
            fireDelaySec = 0.7,
            projectileType = function() -- projectileType | line: 6932
                return "mage_spell_fire"
            end,
            launchSound = {
                GameSound.WHIM_CAST_FIRE_1,
                GameSound.WHIM_CAST_FIRE_2,
                GameSound.WHIM_CAST_FIRE_3
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            }
        },
        mage_spell_ice = {
            fireDelaySec = 0.7,
            projectileType = function() -- projectileType | line: 6942
                return "mage_spell_ice"
            end,
            launchSound = {
                GameSound.WHIM_CAST_ICE_1,
                GameSound.WHIM_CAST_ICE_2,
                GameSound.WHIM_CAST_ICE_3
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            }
        },
        mage_spell_nature = {
            fireDelaySec = 0.7,
            projectileType = function() -- projectileType | line: 6952
                return "mage_spell_nature"
            end,
            launchSound = {
                GameSound.WHIM_CAST_NATURE_1,
                GameSound.WHIM_CAST_NATURE_2,
                GameSound.WHIM_CAST_NATURE_3
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            }
        }
    }
}
t7[ItemType.NATURES_ESSENCE_1] = {
    displayName = "Nature's Essence I",
    removeFromCustoms = true,
    image = BedwarsImageId.NATURES_ESSENCE
}
t7[ItemType.NATURES_ESSENCE_2] = {
    displayName = "Nature's Essence II",
    removeFromCustoms = true,
    image = BedwarsImageId.NATURES_ESSENCE
}
t7[ItemType.NATURES_ESSENCE_3] = {
    displayName = "Nature's Essence III",
    removeFromCustoms = true,
    image = BedwarsImageId.NATURES_ESSENCE
}
t7[ItemType.NATURES_ESSENCE_4] = {
    displayName = "Nature's Essence IV",
    removeFromCustoms = true,
    image = BedwarsImageId.NATURES_ESSENCE
}
t7[ItemType.DAMAGE_ORB_EMERALD] = {
    displayName = "Damage Orb",
    description = "Grants +2% damage.",
    removeFromCustoms = true,
    image = BedwarsImageId.ALCHEMIZE_ORB_EMERALD
}
t7[ItemType.DAMAGE_ORB_DIAMOND] = {
    displayName = "Damage Orb",
    description = "Grants +2% damage.",
    removeFromCustoms = true,
    image = BedwarsImageId.ALCHEMIZE_ORB_DIAMOND
}
PINATA = ItemType.DRAGON_EGG
t8 = {
    displayName = "Dragon Egg"
}
t9 = {
    health = 500,
    unbreakable = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 6999
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.LUCKY_BLOCK_BREAK)
end

t8.block = t9
t7[PINATA] = t8
t7[ItemType.WORMHOLE] = {
    displayName = "Wormhole",
    description = "Teleport to base while standing still.",
    image = images.items.wormhole_image,
    consumable = {
        consumeTime = 0.5,
        cancelOnDamage = true,
        walkSpeedMultiplier = 0,
        soundOverride = GameSound.WORMHOLE_USE,
        animationOverride = AnimationType.RAVEN_HOLD
    },
    maxStackSize = {
        amount = 5
    },
    cooldownId = CooldownId.WORMHOLE
}
t7[ItemType.PUMPKIN_SEEDS] = {
    displayName = "Pumpkin Seeds",
    description = "Can be harvested into a throwable explosive!",
    sharingDisabled = true,
    image = images.kits.farmer_cletus.pumpkin_seeds_image,
    placesBlock = {
        blockType = ItemType.PUMPKIN
    }
}
PINATA = ItemType.PUMPKIN
t8 = {
    displayName = "Pumpkin",
    image = BedwarsImageId.PUMPKIN_BOMB
}
t9 = {
    health = 5,
    denyPlaceOn = true,
    seeThrough = true,
    disableInventoryPickup = true,
    hideDamageTextures = true,
    flammable = true,
    flameSpreadStopChance = 0.4,
    disableFlamableByTeammates = true,
    breakType = BreakBlockDamageType.WOOD,
    placedBy = {
        itemType = ItemType.PUMPKIN_SEEDS
    }
}

function t9.createPlaceAudioPlayers() -- line: 7042
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.CROP_PLANT_1, GameSound.CROP_PLANT_2, GameSound.CROP_PLANT_3)
end

t9.minecraftConversions = {
    {
        blockId = 8015
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.OIL_SPITTER] = {
    displayName = "Oil Blob",
    sharingDisabled = true,
    image = images.kits.oil_man.oil_consumable_image,
    projectileSource = {
        fireDelaySec = 0.5,
        maxStrengthChargeSec = 3,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 7059
            return "jack_oil_projectile"
        end,
        launchSound = { GameSound.GUMBALL_LAUNCHER_SPLATTER_1 },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.PUMPKIN_BOMB_1] = {
    displayName = "Jack o'Boom",
    sharingDisabled = true,
    image = BedwarsImageId.PUMPKIN_BOMB,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 7076
            return "pumpkin_bomb_1"
        end,
        ammoItemTypes = { ItemType.PUMPKIN_BOMB_1 },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.PUMPKIN_BOMB_2] = {
    displayName = "Jack o'Boom (Large)",
    sharingDisabled = true,
    image = BedwarsImageId.PUMPKIN_BOMB,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 7094
            return "pumpkin_bomb_2"
        end,
        ammoItemTypes = { ItemType.PUMPKIN_BOMB_2 },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.PUMPKIN_BOMB_3] = {
    displayName = "Jack o'Boom (Huge)",
    sharingDisabled = true,
    image = BedwarsImageId.PUMPKIN_BOMB,
    projectileSource = {
        fireDelaySec = 0.15,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 7112
            return "pumpkin_bomb_3"
        end,
        ammoItemTypes = { ItemType.PUMPKIN_BOMB_3 },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.SCEPTER] = {
    displayName = "Scepter of Light",
    sharingDisabled = true,
    image = BedwarsImageId.SCEPTER,
    maxStackSize = {
        amount = 1
    },
    consumable = {
        consumeTime = 1,
        cancelOnDamage = true,
        soundOverride = "None",
        animationOverride = AnimationType.USE_CROSS,
        blockingStatusEffects = { StatusEffectType.GROUNDED }
    }
}
t7[ItemType.BLIND_BOX] = {
    displayName = "Blind Box",
    description = "Contains a random item, no refunds",
    image = images.items.blind_box_image,
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.CHICKEN_SHOP_ITEM] = {
    displayName = "Egg",
    image = images.kits.taliyah.items.chicken_shop_item_image
}
t7[ItemType.CHICKEN_LEATHER] = {
    displayName = "Leather Chicken",
    image = images.kits.taliyah.items.chicken_leather_image
}
t7[ItemType.CHICKEN_IRON] = {
    displayName = "Iron Chicken",
    image = images.kits.taliyah.items.chicken_iron_image
}
t7[ItemType.CHICKEN_DIAMOND] = {
    displayName = "Diamond Chicken",
    image = images.kits.taliyah.items.chicken_diamond_image
}
t7[ItemType.CHICKEN_EMERALD] = {
    displayName = "Emerald Chicken",
    image = images.kits.taliyah.items.chicken_emerald_image
}
t7[ItemType.CHICKEN_VOID] = {
    displayName = "Void Chicken",
    image = images.kits.taliyah.items.chicken_void_image
}
t7[ItemType.NECROMANCER_STAFF] = {
    displayName = "Necromancer Staff",
    sharingDisabled = true,
    image = images.kits.necromancer.necromancer_staff_image,
    projectileSource = {
        fireDelaySec = 0.6,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 7178
            return "deploy_skeleton"
        end,
        launchSound = { GameSound.SPIRITORB_PULL_1 }
    }
}
t7[ItemType.ZENITH_SATELLITE_UPGRADE_2] = {
    displayName = "Satellite Upgrade 2",
    description = "Upgrade Level 2",
    image = images.items.zenith_satellite_upgrade.zenith_satellite_upgrade_2_image
}
t7[ItemType.ZENITH_SATELLITE_UPGRADE_3] = {
    displayName = "Satellite Upgrade 3",
    description = "Upgrade Level 3",
    image = images.items.zenith_satellite_upgrade.zenith_satellite_upgrade_3_image
}
t7[ItemType.SATELLITE_DISH] = {
    displayName = "Satellite Dish",
    description = "Send signals to disrupt your foes, earning resources on their shop purchases.",
    sharingDisabled = true,
    footstepSound = BlockFootstepSound.STONE,
    image = images.kits.disruptor.satellite_dish_image,
    block = {
        health = 20,
        maxPlaced = 1,
        blastProof = true,
        unbreakableByTeammates = true,
        disableEnemyInventoryPickup = true,
        breakType = BreakBlockDamageType.STONE,
        collectionServiceTags = { "satellite-dish" },
        minecraftConversions = {
            {
                blockId = 12016
            }
        }
    }
}
t7[ItemType.GLUE_PROJECTILE] = {
    displayName = "Gloop",
    description = "A throwable glue trap! Hit players will be grounded and slowed.",
    sharingDisabled = true,
    projectileSource = {
        fireDelaySec = 1,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 7220
            return "glue_trap"
        end,
        ammoItemTypes = { ItemType.GLUE_PROJECTILE },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        },
        thirdPerson = {
            fireAnimation = AnimationType.PUNCH
        }
    },
    maxStackSize = {
        amount = 3
    },
    image = images.weapons.glue.glue_projectile_image
}
t7[ItemType.GLUE_TRAP] = {
    displayName = "Glue Trap",
    description = "Glue enemy to the ground",
    removeFromCustoms = true,
    image = images.weapons.fireball.fireball_image
}
t7[ItemType.GLUE_PROJECTILE_CHARGING] = {
    displayName = "Charging Gloop",
    description = "A throwable glue trap! Hit players will be grounded and slowed.",
    sharingDisabled = true,
    projectileSource = {
        fireDelaySec = 1,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 7251
            return "glue_trap_charging"
        end,
        ammoItemTypes = { ItemType.GLUE_PROJECTILE_CHARGING },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        },
        thirdPerson = {
            fireAnimation = AnimationType.PUNCH
        }
    },
    maxStackSize = {
        amount = 3
    },
    image = images.weapons.glue.glue_projectile_charging_image
}
t7[ItemType.GLUE_TRAP_CHARGING] = {
    displayName = "Glue Trap",
    description = "Glue enemy to the ground",
    removeFromCustoms = true,
    image = images.weapons.fireball.fireball_image
}
t7[ItemType.NOXIOUS_SLEDGEHAMMER] = {
    displayName = "Noxious Sledgehammer",
    description = "An infected Sledgehammer that poisons enemies & breaks map blocks.",
    disableDroppingInQueues = { QueueType.INFECTED },
    image = images.weapons.hammers.noxious_sledgehammer_image
}
t7[ItemType.REPAIR_TOOL] = {
    displayName = "Map Repair",
    description = "Throw to repair the map from Sledgehammer strikes",
    image = images.kits.tinker.abilities.repair_tool_image,
    projectileSource = {
        fireDelaySec = 0.3,
        maxStrengthChargeSec = 0.15,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 7289
            return "repair_tool"
        end,
        ammoItemTypes = { ItemType.REPAIR_TOOL },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        },
        thirdPerson = {
            fireAnimation = AnimationType.PUNCH
        }
    }
}
t7[ItemType.FROSTY_HAMMER] = {
    displayName = "Frosty Hammer",
    description = "",
    sharingDisabled = true,
    image = images.kits.adetunde.adetunde_hammer_render,
    sword = {
        damage = 24,
        respectAttackSpeedForEffects = false,
        applyCooldownOnMiss = false,
        noApplyDamageCooldown = false,
        ignoreDamageCooldown = false,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN,
        hitSound = GameSound.JUGGERNAUT_ATTACK_IMPACT_1,
        swingAnimations = {
            AnimationType.FROSTY_HAMMER_1,
            AnimationType.FROSTY_HAMMER_2,
            AnimationType.FROSTY_HAMMER_3
        },
        firstPersonSwingAnimations = { AnimationType.FP_SWING_SWORD }
    }
}
t7[ItemType.ICE_FISHING_ROD] = {
    displayName = "Fishing Rod",
    image = images.kits.fisherman.fishing_rod_image,
    firstPerson = {
        verticalOffset = -1
    }
}
t7[ItemType.LASER_SWORD] = {
    displayName = "Laser Sword",
    image = images.weapons.sword.laser_sword_image,
    sword = {
        damage = 42,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN + 0.1,
        swingSounds = {
            GameSound.LASER_SWORD_SWING_1,
            GameSound.LASER_SWORD_SWING_2,
            GameSound.LASER_SWORD_SWING_3
        },
        hitSound = GameSound.LASER_SWORD_HIT,
        swingAnimations = {
            AnimationType.LASER_SWORD_SWING_2,
            AnimationType.LASER_SWORD_SWING_1
        }
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
PINATA = ItemType.SOLAR_PANEL
t8 = {
    displayName = "Solar Panel",
    image = images.items.solar_panel_image
}
t9 = {
    seeThrough = true,
    health = 30,
    noSuffocation = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 7351
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "SolarPanel" }
t9.minecraftConversions = {
    {
        blockId = 12017
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.ORBITAL_SATELLITE_TABLET] = {
    displayName = "Orbital Satellite Tablet",
    description = "Controls the Orbital Satellite Laser",
    image = images.items.orbital_satellite_tablet_image,
    consumable = {
        consumeTime = 0
    }
}
PINATA = ItemType.COSMIC_LUCKY_BLOCK
t8 = {
    displayName = "Cosmic Lucky Block"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 15,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 7375
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.COSMIC_LUCKY_BLOCK_HIT)
end

function t9.createBreakAudioPlayers() -- line: 7378
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.COSMIC_LUCKY_BLOCK_BREAK)
end

t9.collectionServiceTags = { "LuckyBlock" }
t9.greedyMesh = {
    textures = {}
}
t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 2
        }
    },
    categories = { LuckyBlockCategory.COSMIC }
}
t9.minecraftConversions = {
    {
        blockId = 12015
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.METEOR_SHOWER] = {
    displayName = "Meteor Shower",
    description = "Summon a barrage of meteors!",
    image = images.weapons.meteor_shower_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 7404
            return "meteor_shower"
        end,
        ammoItemTypes = { ItemType.METEOR_SHOWER },
        launchSound = { GameSound.SWORD_SWING_1 }
    }
}
t7[ItemType.ORIONS_BELT_BOW] = {
    displayName = "Constellation Bow",
    description = "Shoots a constellation of explosive stars.",
    image = images.weapons.bow.orions_belt_bow_image,
    projectileSource = {
        fireDelaySec = 0.3,
        maxStrengthChargeSec = 0.5,
        minStrengthScalar = 0.25,
        walkSpeedMultiplier = 0.25,
        multiShot = true,
        multiShotCount = 3,
        multiShotDelay = 0.1,
        projectileType = function() -- projectileType | line: 7419
            return "star_projectile"
        end,
        ammoItemTypes = { ItemType.STAR },
        launchSound = { GameSound.STAR_FIRE },
        chargeBeginSound = { GameSound.CHARGE_TRIPLE_SHOT },
        thirdPerson = {
            aimAnimation = AnimationType.BOW_AIM,
            fireAnimation = AnimationType.BOW_FIRE,
            drawAnimation = AnimationType.BOW_DRAW
        }
    }
}
t7[ItemType.STAR] = {
    displayName = "Star",
    description = "Ammo for the Constellation Bow.",
    hotbarFillRight = true,
    image = images.items.star_image
}
t7[ItemType.SPARKLER] = {
    displayName = "Sparkler Sword",
    image = images.weapons.fireworks.sparkler_image,
    sword = {
        damage = 38,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
PINATA = ItemType.NEW_YEARS_LUCKY_BLOCK
t8 = {
    displayName = "New Years Lucky Block"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 15,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 7461
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.LUCKY_BLOCK_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 12016
    }
}
t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 2
        }
    },
    categories = { LuckyBlockCategory.NEW_YEARS }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.SPARKLING_APPLE_JUICE] = {
    displayName = "Sparkling Apple Juice",
    description = "Drink to gain a one minute speed and jump boost!",
    image = images.items.sparkling_apple_juice_image,
    consumable = {
        consumeTime = 1,
        potion = true
    }
}
t7[ItemType.TELEPORT_HAT] = {
    displayName = "Teleport Hat",
    description = "Throw onto target players to gain the a teleport and peek ability.",
    sharingDisabled = true,
    image = images.kits.hatter.teleport_hat_image,
    maxStackSize = {
        amount = 1
    },
    projectileSource = {
        fireDelaySec = 10,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 7499
            return "teleport_hat"
        end,
        ammoItemTypes = { ItemType.TELEPORT_HAT },
        launchSound = { GameSound.SNOWBALL_THROW },
        cooldownId = CooldownId.HAT_TOSS,
        cooldownBar = {
            colorGradient = ColorSequence.new(Color3.fromRGB(235, 95, 180))
        }
    }
}
t7[ItemType.OWL_ORB] = {
    displayName = "OWL",
    sharingDisabled = true,
    keepOnDeath = true,
    image = images.kits.owl.owl_orb_image,
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.OWL_SHOOTER] = {
    displayName = "OWL",
    sharingDisabled = true,
    image = BedwarsImageId.SCEPTER,
    maxStackSize = {
        amount = 1
    },
    projectileSource = {
        fireDelaySec = 0.2,
        projectileType = function() -- projectileType | line: 7530
            return "owl_projectile"
        end,
        launchSound = { GameSound.TURRET_SHOOT },
        relativeOverride = {
            relX = 0.01,
            relY = 0.01,
            relZ = 0.01
        }
    }
}
PINATA = ItemType.FIRE_SHEEP_STATUE
t8 = {
    displayName = "Fire Sheep Statue",
    image = images.items.fire_sheep_statue_image
}
t9 = {
    seeThrough = true,
    unbreakableByTeammates = true,
    disableInventoryPickup = true,
    maxPlaced = 1,
    noSuffocation = true,
    health = 1E+05,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 7547
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = {}
t9.minecraftConversions = {
    {
        blockId = 656
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.PURPLE_HAY_BALE] = {
    displayName = "Purple Hay Bale",
    description = "Used to feed Fire Sheep",
    image = images.items.purple_hay_bale_image
}
t7[ItemType.TELEPORTING_HATTER] = {
    displayName = "Teleporting Hatter",
    description = "N/A",
    image = images.items.purple_hay_bale_image
}
t7[ItemType.GOLDEN_APPLE] = {
    displayName = "Golden Apple",
    description = "Instantly heal, then heal over time and gain a damage reduction buff",
    image = images.kits.baker.golden_apple_image,
    consumable = {
        consumeTime = 1.2
    },
    maxStackSize = {
        amount = 3
    }
}
t7[ItemType.RAINBOW_BOW] = {
    displayName = "Spectrum Bow",
    description = "Shoot rainbow arrows that split into many different explosions.",
    image = images.weapons.rainbow.rainbow_bow_image,
    projectileSource = {
        fireDelaySec = 0.3,
        maxStrengthChargeSec = 0.5,
        minStrengthScalar = 0.25,
        walkSpeedMultiplier = 0.25,
        projectileType = function() -- projectileType | line: 7588
            return "rainbow_arrow"
        end,
        ammoItemTypes = { ItemType.RAINBOW_ARROW },
        launchSound = { GameSound.NEW_BOW_FIRE },
        chargeBeginSound = { GameSound.BOW_DRAW },
        thirdPerson = {
            aimAnimation = AnimationType.BOW_AIM,
            fireAnimation = AnimationType.BOW_FIRE,
            drawAnimation = AnimationType.BOW_DRAW
        }
    }
}
t7[ItemType.RAINBOW_ARROW] = {
    displayName = "Spectrum Arrow",
    description = "Ammo for the Spectrum Bow.",
    hotbarFillRight = true,
    image = images.weapons.arrow.rainbow_arrow_image
}
t7[ItemType.RAINBOW_AXE] = {
    displayName = "Radiant Axe",
    description = "Impale enemies with fragments of light.",
    image = images.weapons.rainbow.rainbow_axe_image,
    sword = {
        damage = 35,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackSpeed = 0.75,
        knockbackMultiplier = {
            horizontal = 1.5,
            vertical = 0.8
        },
        swingSounds = {
            GameSound.JUGGERNAUT_ATTACK_SWING_1,
            GameSound.JUGGERNAUT_ATTACK_SWING_2
        }
    }
}
t7[ItemType.DOUBLE_RAINBOW_BOOTS] = {
    displayName = "Double Rainbow Boots",
    description = "Jump through seven colors of the rainbow!",
    image = images.items.armor.double_rainbow_boots_image,
    armor = {
        damageReductionMultiplier = 0.24,
        slot = ArmorSlot.BOOTS
    }
}
t7[ItemType.RAINBOW_STAFF] = {
    displayName = "Mirage Staff",
    description = "Create rainbow bridges that give a speed boost for you and your team!",
    image = images.items.rainbow_staff_image,
    multiProjectileSource = {
        rainbow_bridge = {
            fireDelaySec = 8,
            maxStrengthChargeSec = 0.25,
            minStrengthScalar = 0.7692307692307692,
            projectileType = function() -- projectileType | line: 7642
                return "rainbow_bridge"
            end,
            launchSound = {
                GameSound.WHIM_CAST_BASE_1,
                GameSound.WHIM_CAST_BASE_2,
                GameSound.WHIM_CAST_BASE_3
            },
            thirdPerson = {
                fireAnimation = AnimationType.WIZARD_LIGHTNING_CAST
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            },
            cooldownId = CooldownId.RAINBOW_STAFF
        },
        rainbow_bridge_gadget = {
            fireDelaySec = 8,
            maxStrengthChargeSec = 0.25,
            minStrengthScalar = 0.7692307692307692,
            projectileType = function() -- projectileType | line: 7658
                return "rainbow_bridge_gadget"
            end,
            launchSound = {
                GameSound.WHIM_CAST_BASE_1,
                GameSound.WHIM_CAST_BASE_2,
                GameSound.WHIM_CAST_BASE_3
            },
            thirdPerson = {
                fireAnimation = AnimationType.WIZARD_LIGHTNING_CAST
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            },
            cooldownId = CooldownId.RAINBOW_STAFF
        }
    }
}
t7[ItemType.RAINBOW_BACKPACK] = {
    displayName = "Prismatic Backpack",
    description = "Summon prisms that attack nearby enemies.",
    image = images.items.backpacks.rainbow_backpack_image,
    maxStackSize = {
        amount = 1
    },
    backpack = {
        activeAbility = false
    }
}
t7[ItemType.MURDERER_DAGGER] = {
    displayName = "Murderer Dagger",
    sharingDisabled = true,
    image = images.kits.dragon_sword.skins.crossed_swords
}
t7[ItemType.SHERIFF_CROSSBOW] = {
    displayName = "Sheriff Crossbow",
    sharingDisabled = true,
    projectileSource = {
        walkSpeedMultiplier = 0.35,
        projectileType = function() -- projectileType | line: 7695
            return "sheriff_crossbow_arrow"
        end,
        fireDelaySec = BaseWeaponBalance.CROSSBOW_FIRE_DELAY,
        launchSound = { GameSound.NEW_BOW_FIRE },
        reload = {
            reloadSound = { GameSound.CROSSBOW_RELOAD }
        },
        firstPerson = {
            aimAnimation = AnimationType.FP_CROSSBOW_AIM,
            fireAnimation = AnimationType.FP_CROSSBOW_FIRE
        },
        thirdPerson = {
            aimAnimation = AnimationType.CROSSBOW_AIM,
            fireAnimation = AnimationType.CROSSBOW_FIRE
        }
    },
    image = images.kits.archer.glitch_tactical_crossbow_image
}
t7[ItemType.MURDERER_THROWING_KNIFE] = {
    displayName = "Throwing Knife",
    description = "Deadly.",
    sharingDisabled = true,
    image = images.game_modes.murderer.murderer_throwing_knife_image,
    projectileSource = {
        fireDelaySec = 7,
        projectileType = function() -- projectileType | line: 7720
            return "murderer_throwing_knife"
        end
    }
}
t7[ItemType.BEEHIVE_GRENADE] = {
    displayName = "Beehive Grenade",
    description = "Explosive beehive that comes with a large kick! Hitting yourself will reset glide cooldown.",
    sharingDisabled = true,
    image = images.kits.queen_bee.beehive_grenade_image,
    maxStackSize = {
        amount = QueenBeeUtil.MAX_BEEHIVE_GRENADES
    },
    projectileSource = {
        fireDelaySec = 0.3,
        projectileType = function() -- projectileType | line: 7736
            return "beehive_grenade"
        end,
        ammoItemTypes = { ItemType.BEEHIVE_GRENADE },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {
            fireAnimation = AnimationType.GRENADE_THROW
        }
    }
}
PINATA = ItemType.RAINBOW_LUCKY_BLOCK
t8 = {
    displayName = "Rainbow Lucky Block"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 30,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 7751
    -- upvalues: RandomUtil (copy), GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(RandomUtil.fromList(GameSound.RAINBOW_LB_HIT_1, GameSound.RAINBOW_LB_HIT_2, GameSound.RAINBOW_LB_HIT_3))
end

t9.collectionServiceTags = { "LuckyBlock" }
t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 2
        }
    },
    categories = { LuckyBlockCategory.RAINBOW },
    allowedPolarity = { LuckyBlockPolarity.NEGATIVE }
}
t9.minecraftConversions = {
    {
        blockId = 657
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.RAINBOW_POT_OF_GOLD
t8 = {
    displayName = "Rainbow Pot of Gold"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 1000,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 7774
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.RAINBOW_OPEN_POT_OF_GOLD)
end

t9.collectionServiceTags = { "LuckyBlock" }
t9.luckyBlock = {
    timeBetweenDropsSec = 0.2,
    drops = {
        {
            luckMultiplier = 2
        },
        {
            luckMultiplier = 2
        },
        {
            luckMultiplier = 4
        }
    },
    categories = { LuckyBlockCategory.RAINBOW },
    allowedPolarity = { LuckyBlockPolarity.POSITIVE }
}
t9.minecraftConversions = {
    {
        blockId = 658
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.RAINBOW_KEY] = {
    displayName = "Rainbow Key",
    image = images.items.rainbow_key_image,
    firstPerson = {
        verticalOffset = -0.8
    }
}
t7[ItemType.DRILL] = {
    displayName = "Drill",
    sharingDisabled = true,
    image = BedwarsImageId.Drill_RENDER
}
t7[ItemType.DRILL_CONTROLLER] = {
    displayName = "Tablet",
    sharingDisabled = true,
    keepOnDeath = true,
    image = images.kits.drill.drill_controller_image
}
PINATA = ItemType.LANTERN_BLOCK
t8 = {
    displayName = "Lantern Block",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 10,
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        emissiveTextureBrightness = 2,
        textures = {}
    }
}

function t9.createPlaceAudioPlayers() -- line: 7825
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.minecraftConversions = {
    {
        blockId = 123
    }
}
t9.pointLight = {
    Brightness = 1,
    Shadows = true,
    Range = 27,
    Color = Color3.fromRGB(255, 194, 166)
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.AQUAMARINE_LANTERN
t8 = {
    displayName = "Aquamarine Lantern",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 10,
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        emissiveTextureBrightness = 2,
        textures = {}
    }
}

function t9.createPlaceAudioPlayers() -- line: 7849
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.minecraftConversions = {
    {
        blockId = 169
    }
}
t9.pointLight = {
    Brightness = 1,
    Shadows = true,
    Range = 27,
    Color = Color3.fromRGB(219, 255, 255)
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.GLOWSTONE
t8 = {
    displayName = "Glowstone",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 10,
    breakType = BreakBlockDamageType.DIRT,
    greedyMesh = {
        emissiveTextureBrightness = 2,
        textures = {}
    }
}

function t9.createPlaceAudioPlayers() -- line: 7873
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.minecraftConversions = {
    {
        blockId = 89
    }
}
t9.pointLight = {
    Brightness = 1,
    Shadows = true,
    Range = 27,
    Color = Color3.fromRGB(255, 247, 214)
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.SAND_SPEAR] = {
    displayName = "Skorp Stinger",
    description = "Damages enemies and can be stuck to surfaces to bounce players into the air.",
    image = images.weapons.spears.sand_spear_image,
    maxStackSize = {
        amount = 99
    },
    projectileSource = {
        fireDelaySec = 0.7,
        maxStrengthChargeSec = 0.25,
        walkSpeedMultiplier = 0.7,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 7896
            return "sand_spear"
        end,
        ammoItemTypes = { ItemType.SAND_SPEAR },
        launchSound = { GameSound.SAND_SPEAR_THROW },
        firstPerson = {
            fireAnimation = AnimationType.SPEAR_THROW
        },
        thirdPerson = {
            fireAnimation = AnimationType.SPEAR_THROW
        }
    }
}
t7[ItemType.EGG_LAUNCHER] = {
    displayName = "Egg Launcher",
    removeFromCustoms = true,
    image = images.weapons.egg_launcher_image,
    projectileSource = {
        fireDelaySec = 2.2,
        activeReload = true,
        projectileType = function() -- projectileType | line: 7917
            return "easter_egg"
        end,
        ammoItemTypes = { ItemType.EASTER_EGG_PROJECTILE },
        launchSound = { GameSound.EGG_LAUNCH },
        thirdPerson = {
            fireAnimation = AnimationType.ROCKET_LAUNCHER_SHOT,
            aimAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
        }
    }
}
t7[ItemType.EASTER_EGG_PROJECTILE] = {
    displayName = "EGG",
    hotbarFillRight = true,
    image = images.items.easter_egg_projectile_image
}
PINATA = ItemType.FLOWER_BOW
t8 = {
    displayName = "Floral Bow",
    sharingDisabled = true
}
t9 = {
    fireDelaySec = 0.6,
    maxStrengthChargeSec = 0.65,
    minStrengthScalar = 0.3333333333333333,
    walkSpeedMultiplier = 0.35,
    multiShotChargeTime = 0.8
}

function t9.projectileType(p21) -- line: 7939
    -- upvalues: ItemType (copy)
    if p21 == ItemType.IRON_ARROW then
        return "flower_arrow_iron"
    end

    if p21 == ItemType.ARROW then
    end

    return "flower_arrow"
end

t9.ammoItemTypes = {
    ItemType.ARROW,
    ItemType.IRON_ARROW
}
t9.launchSound = { GameSound.NEW_BOW_FIRE }
t9.chargeBeginSound = { GameSound.BOW_DRAW }
t9.thirdPerson = {
    aimAnimation = AnimationType.BOW_AIM,
    fireAnimation = AnimationType.BOW_FIRE,
    drawAnimation = AnimationType.BOW_DRAW
}
t8.projectileSource = t9
t8.firstPerson = {
    verticalOffset = 0
}
t8.image = BedwarsImageId.FLOWER_BOW
t7[PINATA] = t8
PINATA = ItemType.FLOWER_CROSSBOW
t8 = {
    displayName = "Floral Crossbow",
    sharingDisabled = true
}
t9 = {
    walkSpeedMultiplier = 0.35,
    multiShotChargeTime = 1.3
}

function t9.projectileType(p22) -- line: 7973
    -- upvalues: ItemType (copy)
    if p22 == ItemType.IRON_ARROW then
        return "flower_crossbow_arrow_iron"
    end

    if p22 == ItemType.ARROW then
    end

    return "flower_crossbow_arrow"
end

t9.ammoItemTypes = {
    ItemType.ARROW,
    ItemType.IRON_ARROW
}
t9.fireDelaySec = BaseWeaponBalance.CROSSBOW_FIRE_DELAY
t9.launchSound = { GameSound.NEW_BOW_FIRE }
t9.reload = {
    reloadSound = { GameSound.CROSSBOW_RELOAD }
}
t9.firstPerson = {
    aimAnimation = AnimationType.FP_CROSSBOW_AIM,
    fireAnimation = AnimationType.FP_CROSSBOW_FIRE
}
t9.thirdPerson = {
    aimAnimation = AnimationType.CROSSBOW_AIM,
    fireAnimation = AnimationType.CROSSBOW_FIRE
}
t8.projectileSource = t9
t8.image = BedwarsImageId.FLOWER_CROSSBOW
t7[PINATA] = t8
PINATA = ItemType.FLOWER_HEADHUNTER
t8 = {
    displayName = "Floral Headhunter",
    description = "Nature's adaptation of the legendary Headhunter. Attracts a swarm of bees!",
    sharingDisabled = true
}
t9 = {
    walkSpeedMultiplier = 0.35
}

function t9.projectileType(p23) -- line: 8008
    -- upvalues: ItemType (copy)
    if p23 == ItemType.FIREWORK_ARROW then
        return "headhunter_firework_arrow"
    end

    if p23 == ItemType.IRON_ARROW then
        return "flower_headhunter_arrow_iron"
    end

    if p23 == ItemType.ARROW then
    end

    return "flower_headhunter_arrow"
end

t9.ammoItemTypes = {
    ItemType.FIREWORK_ARROW,
    ItemType.ARROW,
    ItemType.IRON_ARROW
}
t9.fireDelaySec = BaseWeaponBalance.HEADHUNTER_FIRE_DELAY
t9.launchSound = {
    GameSound.HEADHUNTER_SHOOT_1,
    GameSound.HEADHUNTER_SHOOT_2,
    GameSound.HEADHUNTER_SHOOT_3,
    GameSound.HEADHUNTER_SHOOT_4
}
t9.reload = {
    reloadSound = { GameSound.CROSSBOW_RELOAD }
}
t9.firstPerson = {
    aimAnimation = AnimationType.HEADHUNTER_AIM_FP,
    fireAnimation = AnimationType.HEADHUNTER_SHOOT_FP
}
t9.thirdPerson = {
    aimAnimation = AnimationType.HEADHUNTER_AIM,
    fireAnimation = AnimationType.HEADHUNTER_SHOOT
}
t8.projectileSource = t9
t8.image = images.kits.flower_bee.flower_headhunter_image
t7[PINATA] = t8
t7[ItemType.DESERT_POT] = {
    displayName = "Pot",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 8023
            }
        }
    }
}
t7[ItemType.PIRATE_GUNPOWDER_BARREL] = {
    displayName = "Gunpowder Barrel",
    image = images.items.pirate.pirate_gunpowder_barrel_image,
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        health = 1,
        disableInventoryPickup = true,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "ExplosiveBarrel" },
        minecraftConversions = {
            {
                blockId = 8024
            }
        }
    },
    maxStackSize = {
        amount = 10
    }
}
t7[ItemType.ORANGE] = {
    displayName = "Health Orange",
    description = "Consume to heal a small amount",
    image = images.items.orange_image,
    consumable = {
        consumeTime = 0.8,
        requiresMissingHealth = true,
        consumeCooldown = 0.5
    },
    maxStackSize = {
        amount = 4
    }
}
t7[ItemType.TREASURE_CHEST] = {
    displayName = "Treasure Chest",
    description = "Open for a chance at pirate's treasure",
    image = images.items.treasure_chest_image,
    consumable = {
        consumeTime = 0.6,
        consumeCooldown = 0.5,
        soundOverride = "",
        walkSpeedMultiplier = 0,
        animationOverride = AnimationType.USE_CROSS
    }
}
t7[ItemType.HEADHUNT_SKULL] = {
    displayName = "Skull",
    sharingDisabled = true,
    hotbarFillRight = true,
    description = "The skull of an enemy. Turn in at drop points to earn points",
    disableDroppedItemMerge = true,
    image = BedwarsImageId.CRYPT_SKULL_RENDER
}
t7[ItemType.MYSTERIOUS_BOX] = {
    displayName = "Mysterious Box",
    sharingDisabled = true,
    image = images.items.blind_box_image,
    consumable = {
        consumeTime = 0.5,
        soundOverride = "None",
        animationOverride = AnimationType.OPEN_CRATE
    }
}
t7[ItemType.WIZARD_STICK] = {
    displayName = "Magic Wand",
    description = "Actually just an ordinary twig that can be found anywhere",
    sharingDisabled = true,
    keepOnDeath = true,
    image = images.kits.wizard.wizard_stick_image,
    sword = {
        damage = 15,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.MERCHANT_REGION] = {
    displayName = "Merchant Region Block",
    block = {
        breakType = BreakBlockDamageType.STONE
    }
}
t7[ItemType.MERCHANT_DAMAGE_BUFF] = {
    displayName = "Damage Buff",
    removeFromCustoms = true
}
t7[ItemType.MERCHANT_HEAL_BUFF] = {
    displayName = "Healing Buff",
    removeFromCustoms = true
}
PINATA = ItemType.HEADHUNTER
t8 = {
    displayName = "Headhunter",
    description = "A legendary weapon of unmatched precision and deadly force, the Headhunter was crafted for the expert hunter. Hit headshots for massive damage!",
    sharingDisabled = true
}
t9 = {
    walkSpeedMultiplier = 0.35,
    multiShotChargeTime = 2
}

function t9.projectileType(p24) -- line: 8144
    -- upvalues: ItemType (copy)
    if p24 == ItemType.FIREWORK_ARROW then
        return "headhunter_firework_arrow"
    end

    if p24 == ItemType.IRON_ARROW then
        return "headhunter_arrow_iron"
    end

    if p24 == ItemType.ARROW then
    end

    return "headhunter_arrow"
end

t9.ammoItemTypes = {
    ItemType.FIREWORK_ARROW,
    ItemType.ARROW,
    ItemType.IRON_ARROW
}
t9.fireDelaySec = BaseWeaponBalance.HEADHUNTER_FIRE_DELAY
t9.launchSound = {
    GameSound.HEADHUNTER_SHOOT_1,
    GameSound.HEADHUNTER_SHOOT_2,
    GameSound.HEADHUNTER_SHOOT_3,
    GameSound.HEADHUNTER_SHOOT_4
}
t9.reload = {
    reloadSound = { GameSound.CROSSBOW_RELOAD }
}
t9.firstPerson = {
    aimAnimation = AnimationType.HEADHUNTER_AIM_FP,
    fireAnimation = AnimationType.HEADHUNTER_SHOOT_FP
}
t9.thirdPerson = {
    aimAnimation = AnimationType.HEADHUNTER_AIM,
    fireAnimation = AnimationType.HEADHUNTER_SHOOT
}
t8.projectileSource = t9
t8.replaces = { ItemType.WOOD_CROSSBOW }
t8.image = images.weapons.headhunter_image
t7[PINATA] = t8
t7[ItemType.FORGE] = {
    displayName = "Forge",
    block = {
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.STONE,
        collectionServiceTags = { "forge-block" },
        minecraftConversions = {
            {
                blockId = 8025
            }
        }
    }
}
t7[ItemType.CAKE_ONE] = {
    displayName = "Cake",
    block = {
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.STONE,
        collectionServiceTags = { "cake" },
        minecraftConversions = {
            {
                blockId = 8025
            }
        }
    }
}
t7[ItemType.CAKE_THREE] = {
    displayName = "Cake",
    block = {
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.STONE,
        collectionServiceTags = { "cake" },
        minecraftConversions = {
            {
                blockId = 8025
            }
        }
    }
}
PINATA = ItemType.FLYING_LUCKY_BLOCK
t8 = {
    displayName = "Flying Lucky Block",
    image = images.items.flying_lucky_block_image
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 15,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 8220
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.LUCKY_BLOCK_BREAK)
end

t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 2
        }
    },
    categories = { LuckyBlockCategory.FLYING }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.FLYING_CLOUD_DEPLOY] = {
    displayName = "Flying Cloud",
    description = "Weaponized floating cloud of destruction",
    image = images.items.deployables.flying_cloud_deploy_image,
    consumable = {
        consumeTime = 1,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.SKY_SCYTHE] = {
    displayName = "Sky Scythe",
    sharingDisabled = true,
    sword = {
        damage = 50,
        attackSpeed = 1,
        applyCooldownOnMiss = true,
        respectAttackSpeedForEffects = true,
        swingAnimations = { AnimationType.INFERNO_SWORD_SPIN },
        firstPersonSwingAnimations = { AnimationType.FP_INFERNO_SWORD_SPIN },
        swingSounds = {
            GameSound.SKY_SCYTHE_1,
            GameSound.SKY_SCYTHE_2,
            GameSound.SKY_SCYTHE_3
        }
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    image = images.weapons.scythe.sky_scythe_image
}
t7[ItemType.FLYING_BACKPACK] = {
    displayName = "Flying Backpack",
    description = "It's got wings!",
    image = images.items.backpacks.flying_backpack_image,
    maxStackSize = {
        amount = 1
    },
    backpack = {
        cooldown = 1,
        activeAbility = true
    }
}
t7[ItemType.IMPULSE_GUN] = {
    displayName = "Impulse Gun",
    description = "Use with caution.",
    maxStackSize = {
        amount = 1
    },
    thirdPerson = {
        holdAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
    },
    image = BedwarsImageId.IMPULSE_GUN_RENDER
}
t7[ItemType.WOOD_DAGGER] = createDaggerMeta({
    displayName = "Wood Dagger",
    description = "Dash behind your enemy and strike them in the back for bonus damage.",
    damage = 8,
    image = BedwarsImageId.WOOD_DAGGER
})
t7[ItemType.STONE_DAGGER] = createDaggerMeta({
    displayName = "Stone Dagger",
    description = "Dash behind your enemy and strike them in the back for bonus damage. Downgrades to Wood Dagger on death.",
    damage = 11,
    image = BedwarsImageId.STONE_DAGGER,
    replaces = { ItemType.WOOD_DAGGER }
})
t7[ItemType.IRON_DAGGER] = createDaggerMeta({
    displayName = "Iron Dagger",
    description = "Dash behind your enemy and strike them in the back for bonus damage. Downgrades to Stone Dagger on death.",
    damage = 15,
    image = BedwarsImageId.IRON_DAGGER,
    replaces = {
        ItemType.WOOD_DAGGER,
        ItemType.STONE_DAGGER
    }
})
t7[ItemType.DIAMOND_DAGGER] = createDaggerMeta({
    displayName = "Diamond Dagger",
    description = "Dash behind your enemy and strike them in the back for bonus damage. Downgrades to Iron Dagger on death.",
    damage = 21,
    image = BedwarsImageId.DIAMOND_DAGGER,
    replaces = {
        ItemType.WOOD_DAGGER,
        ItemType.STONE_DAGGER,
        ItemType.IRON_DAGGER
    }
})
PINATA = ItemType.MYTHIC_DAGGER
t9 = {
    displayName = "Deathbloom",
    damage = 28,
    image = BedwarsImageId.MYTHIC_DAGGER,
    replaces = {
        ItemType.WOOD_DAGGER,
        ItemType.STONE_DAGGER,
        ItemType.IRON_DAGGER,
        ItemType.DIAMOND_DAGGER
    }
}
t9.itemCatalog = {
    collection = ItemCatalogCollection.MYTHIC_WEAPON,
    summary = "Dagger that applies " .. tostring(ItemBalanceFile[ItemType.MYTHIC_DAGGER].poisonDurationSec) .. "s of poison on hit. Downgrades to Diamond Dagger on death."
}
t7[PINATA] = createDaggerMeta(t9)
t7[ItemType.FISHERMAN_DAGGER] = createDaggerMeta({
    displayName = "Soggy Deathbloom",
    damage = 24,
    sharingDisabled = true,
    image = BedwarsImageId.MYTHIC_DAGGER,
    replaces = {
        ItemType.WOOD_DAGGER,
        ItemType.STONE_DAGGER,
        ItemType.IRON_DAGGER,
        ItemType.DIAMOND_DAGGER
    }
})
t7[ItemType.WOOD_SCYTHE] = createScytheMeta({
    displayName = "Wood Scythe",
    description = "Attack enemies from farther away and pull them toward you.",
    damage = 20,
    image = BedwarsImageId.WOOD_SCYTHE
})
t7[ItemType.STONE_SCYTHE] = createScytheMeta({
    displayName = "Stone Scythe",
    description = "Attack enemies from farther away and pull them toward you. Downgrades to Wood Scythe on death.",
    damage = 25,
    image = BedwarsImageId.STONE_SCYTHE,
    replaces = { ItemType.STONE_SCYTHE }
})
t7[ItemType.IRON_SCYTHE] = createScytheMeta({
    displayName = "Iron Scythe",
    description = "Attack enemies from farther away and pull them toward you. Downgrades to Stone Scythe on death.",
    damage = 30,
    image = BedwarsImageId.IRON_SCYTHE,
    replaces = {
        ItemType.STONE_SCYTHE,
        ItemType.STONE_SCYTHE
    }
})
t7[ItemType.DIAMOND_SCYTHE] = createScytheMeta({
    displayName = "Diamond Scythe",
    description = "Attack enemies from farther away and pull them toward you. Downgrades to Iron Scythe on death.",
    damage = 42,
    image = BedwarsImageId.DIAMOND_SCYTHE,
    replaces = {
        ItemType.STONE_SCYTHE,
        ItemType.STONE_SCYTHE,
        ItemType.IRON_SCYTHE
    }
})
t7[ItemType.MYTHIC_SCYTHE] = createScytheMeta({
    displayName = "Nocturne",
    damage = 54,
    description = "The Nocturne's charged attack ignores a large amount of the enemy's armor. Downgrades to Diamond Scythe on death.",
    image = BedwarsImageId.MYTHIC_SCYTHE,
    replaces = {
        ItemType.STONE_SCYTHE,
        ItemType.STONE_SCYTHE,
        ItemType.IRON_SCYTHE,
        ItemType.DIAMOND_SCYTHE
    },
    itemCatalog = {
        collection = ItemCatalogCollection.MYTHIC_WEAPON
    }
})
t7[ItemType.FISHERMAN_SCYTHE] = createScytheMeta({
    displayName = "Rusted Nocturne",
    damage = 46,
    sharingDisabled = true,
    image = BedwarsImageId.MYTHIC_SCYTHE,
    replaces = {
        ItemType.STONE_SCYTHE,
        ItemType.STONE_SCYTHE,
        ItemType.IRON_SCYTHE,
        ItemType.DIAMOND_SCYTHE
    }
})
t7[ItemType.HOT_AIR_BALLOON_DEPLOY] = {
    displayName = "Hot Air Balloon",
    description = "Take your whole team to the skies!",
    image = images.items.deployables.hot_air_balloon_deploy_image,
    consumable = {
        consumeTime = 2,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.SPIRIT_BRIDGE] = {
    displayName = "Spirit Bridge",
    description = "",
    sharingDisabled = true,
    image = images.kits.ignis.spirit_bridge_image,
    maxStackSize = {
        amount = 2
    },
    projectileSource = {
        fireDelaySec = 1,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.5,
        walkSpeedMultiplier = 0.6,
        projectileType = function() -- projectileType | line: 8392
            return "spirit_bridge"
        end,
        ammoItemTypes = { ItemType.SPIRIT_BRIDGE },
        launchSound = { GameSound.NEW_BOW_FIRE }
    }
}
t7[ItemType.TEAM_CRATE] = {
    displayName = "Team Crate",
    image = images.items.team_crate_image,
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastProof = true,
        health = 30,
        seeThrough = true,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "chest", "team-crate" }
    }
}
PINATA = ItemType.OG_WOOD_CROSSBOW
t8 = {
    displayName = "Crossbow",
    sharingDisabled = true
}
t9 = {
    walkSpeedMultiplier = 0.35,
    multiShotChargeTime = 1.6
}

function t9.projectileType(p25) -- line: 8418
    -- upvalues: ItemType (copy)
    if p25 == ItemType.FIREWORK_ARROW then
        return "crossbow_firework_arrow"
    end

    if p25 == ItemType.VOLLEY_ARROW then
        return "volley_arrow"
    end

    if p25 == ItemType.IRON_ARROW then
        return "crossbow_arrow_iron"
    end

    if p25 == ItemType.ARROW then
    end

    return "crossbow_arrow"
end

t9.ammoItemTypes = { ItemType.ARROW }
t9.fireDelaySec = BaseWeaponBalance.CROSSBOW_FIRE_DELAY
t9.launchSound = { GameSound.NEW_BOW_FIRE }
t9.reload = {
    reloadSound = { GameSound.CROSSBOW_RELOAD }
}
t9.firstPerson = {
    aimAnimation = AnimationType.FP_CROSSBOW_AIM,
    fireAnimation = AnimationType.FP_CROSSBOW_FIRE
}
t9.thirdPerson = {
    aimAnimation = AnimationType.CROSSBOW_AIM,
    fireAnimation = AnimationType.CROSSBOW_FIRE
}
t8.projectileSource = t9
t8.image = images.weapons.bow.og_wood_crossbow_image
t7[PINATA] = t8
t7[ItemType.OG_DIAMOND_SWORD] = {
    displayName = "Diamond Sword",
    sharingDisabled = true,
    image = images.weapons.sword.diamond_sword_image,
    sword = {
        damage = 35,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.OG_EMERALD_SWORD] = {
    displayName = "Emerald Sword",
    sharingDisabled = true,
    image = images.weapons.sword.emerald_sword_image,
    sword = {
        damage = 47,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.CAN_OF_BEANS] = {
    displayName = "Can of beans",
    description = "Explosive!",
    image = BedwarsImageId.CAN_OF_BEANS,
    consumable = {
        consumeTime = 0.5
    }
}
t7[ItemType.CONDIMENT_GUN] = {
    displayName = "Condiment Gun",
    sharingDisabled = true,
    image = images.weapons.condiment_gun_icon,
    firstPerson = {
        holdAnimation = AnimationType.CONDIMENT_GUN_FP
    }
}
t7[ItemType.WATER_SPRAYING_GUN] = {
    displayName = "Water Spray Gun",
    sharingDisabled = true,
    image = images.weapons.water_spraying_gun_image,
    firstPerson = {
        holdAnimation = AnimationType.CONDIMENT_GUN_FP
    }
}
t7[ItemType.HOTDOG_BAT] = {
    displayName = "Hotdog Bat",
    description = "The time has come to play with your food",
    image = images.weapons.hotdog_bat_image,
    sword = {
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        damage = HotdogBatBalance.ATTACK_DAMAGE,
        attackSpeed = HotdogBatBalance.ATTACK_SPEED,
        attackRange = HotdogBatBalance.ATTACK_RANGE,
        swingSounds = {},
        swingAnimations = { AnimationType.INFERNO_SWORD_SPIN },
        firstPersonSwingAnimations = { AnimationType.FP_INFERNO_SWORD_SPIN },
        knockbackMultiplier = {
            horizontal = HotdogBatBalance.HORIZONTAL_KNOCKBACK,
            vertical = HotdogBatBalance.VERTICAL_KNOCKBACK
        },
        chargedAttack = {
            maxChargeTimeSec = HotdogBatBalance.MAX_CHARGE_TIME,
            minChargeTimeSec = HotdogBatBalance.MIN_CHARGE_TIME,
            attackCooldown = HotdogBatBalance.CHARGED_ATTACK_COOLDOWN,
            bonusKnockback = {
                horizontal = HotdogBatBalance.HORIZONTAL_KNOCKBACK,
                vertical = HotdogBatBalance.VERTICAL_KNOCKBACK
            },
            walkSpeedModifier = {
                multiplier = HotdogBatBalance.CHARGED_WALK_SPEED_MULTIPLIER
            },
            chargingEffects = {
                thirdPersonAnim = AnimationType.INFERNO_SWORD_CHARGE,
                firstPersonAnim = AnimationType.FP_INFERNO_SWORD_CHARGE,
                sound = GameSound.FRYING_PAN_CHARGE
            },
            chargedSwingAnimations = { AnimationType.INFERNO_SWORD_SPIN },
            firstPersonChargedSwingAnimations = { AnimationType.FP_INFERNO_SWORD_SPIN },
            chargedSwingSounds = {}
        }
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.BACON_BLADE] = {
    displayName = "Bacon Blade",
    sharingDisabled = true,
    image = images.weapons.sword.bacon_blade_image,
    sword = {
        damage = BaconBladeBalance.ATTACK_DAMAGE,
        attackSpeed = BaconBladeBalance.SWING_COOLDOWN,
        swingSounds = {
            GameSound.BACON_BLADE_SWING_1,
            GameSound.BACON_BLADE_SWING_2,
            GameSound.BACON_BLADE_SWING_3,
            GameSound.BACON_BLADE_SWING_4
        },
        hitSound = GameSound.BACON_BLADE_HIT_2
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
PINATA = ItemType.FOOD_LUCKY_BLOCK
t8 = {
    displayName = "Food Lucky Block"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 15,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 8567
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.LUCKY_BLOCK_BREAK)
end

t9.greedyMesh = {
    textures = {}
}
t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 2
        }
    },
    categories = { LuckyBlockCategory.FOOD }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.FORK_TRIDENT] = {
    displayName = "Fork Trident",
    description = "A trident worthy of a feast",
    image = images.weapons.spears.fork_trident_image,
    maxStackSize = {
        amount = 1
    },
    sword = {
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        damage = ForkTridentBalance.BASE_ATTACK_DAMAGE,
        knockbackMultiplier = {
            horizontal = ForkTridentBalance.KNOCKBACK_HORIZONTAL_MULTIPLIER
        },
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN,
        attackRange = ForkTridentBalance.ATTACK_RANGE,
        swingAnimations = {
            AnimationType.TWIRLBLADE_ATTACK_1,
            AnimationType.TWIRLBLADE_ATTACK_2
        },
        firstPersonSwingAnimations = {
            AnimationType.FP_TWIRLBLADE_ATTACK_1,
            AnimationType.FP_TWIRLBLADE_ATTACK_2
        },
        swingSounds = {},
        chargedAttack = {
            minChargeTimeSec = ForkTridentBalance.MIN_CHARGE_TIME,
            maxChargeTimeSec = ForkTridentBalance.MAX_CHARGE_TIME,
            attackCooldown = ForkTridentBalance.CHARGED_ATTACK_COOLDOWN,
            walkSpeedModifier = {
                multiplier = ForkTridentBalance.CHARGING_WALK_SPEED_MULTIPLIER
            },
            chargedSwingAnimations = { AnimationType.SPEAR_THROW },
            firstPersonChargedSwingAnimations = { AnimationType.FP_DAGGER_SLASH },
            chargedSwingSounds = { GameSound.FORK_TRIDENT_THROW },
            chargingEffects = {
                firstPersonAnim = AnimationType.FP_DAGGER_CHARGE,
                thirdPersonAnim = AnimationType.SPEAR_STARTUP
            }
        }
    },
    projectileSource = {
        fireDelaySec = 1,
        projectileType = function() -- projectileType | line: 8620
            return "fork_trident_projectile"
        end,
        ammoItemTypes = { ItemType.FORK_TRIDENT }
    },
    firstPerson = {
        scale = 0.8
    }
}
t7[ItemType.FORK_TRIDENT_PROJECTILE] = {
    displayName = "Fork Trident Projectile"
}
t7[ItemType.GUMBALL_LAUNCHER] = {
    displayName = "Gumball Launcher",
    projectileSource = {
        fireDelaySec = 1.5,
        walkSpeedMultiplier = 0.35,
        multiShotChargeTime = 1,
        projectileType = function() -- projectileType | line: 8636
            return "gumball"
        end,
        launchSound = {
            GameSound.GUMBALL_LAUNCHER_SHOT_1,
            GameSound.GUMBALL_LAUNCHER_SHOT_2,
            GameSound.GUMBALL_LAUNCHER_SHOT_3
        }
    },
    thirdPerson = {
        holdAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
    },
    firstPerson = {
        verticalOffset = 0
    },
    image = images.weapons.gumball_launcher_image
}
PINATA = ItemType.GUM_BLOCK
t8 = {
    displayName = "Gum Block",
    footstepSound = BlockFootstepSound.GUM
}
t9 = {
    disableInventoryPickup = true,
    disableEnemyInventoryPickup = true,
    health = 4,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 8657
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GUMBALL_LAUNCHER_SPLATTER_1)
end

t9.collectionServiceTags = { "GumBlock" }
t9.minecraftConversions = {
    {
        blockId = 8026
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.RADIOACTIVE_PLANT
t8 = {
    displayName = "Radioactive Plant",
    description = "Consumes Iron and Diamonds to deal radiation damage to nearby enemy players and blocks.",
    image = images.items.radioactive_plant_image
}
t9 = {
    seeThrough = true,
    health = 18,
    disableInventoryPickup = true,
    maxPlaced = 2,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 8675
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "radioactive-plant" }
t9.minecraftConversions = {
    {
        blockId = 8027
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.BARBARIAN_HELMET] = {
    displayName = "Barbarian Helmet",
    sharingDisabled = true,
    removeFromCustoms = true,
    armor = {
        damageReductionMultiplier = 1,
        slot = ArmorSlot.HELMET
    },
    image = images.locker.lobby_gadgets.barbarian_helmet.barbarian_helmet_lobby_gadget_image
}
t7[ItemType.NEST] = {
    displayName = "Nest",
    block = {
        breakType = BreakBlockDamageType.WOOL
    }
}
t7[ItemType.BROKEN_ARROW_BOARD] = {
    displayName = "Broken Arrow Board",
    block = {
        breakType = BreakBlockDamageType.WOOL,
        collectionServiceTags = { "ArrowBoard" }
    }
}
t7[ItemType.ARROW_BOARD] = {
    displayName = "Arrow Board",
    block = {
        breakType = BreakBlockDamageType.WOOL,
        collectionServiceTags = { "ArrowBoard" }
    }
}
t7[ItemType.WOOD_GAUNTLETS] = createGauntletsMeta({
    displayName = "Wood Gauntlets",
    description = "Punch rapidly to deal more damage with combos.",
    damage = 16,
    image = images.weapons.gauntlets.gauntlets_image
})
t7[ItemType.STONE_GAUNTLETS] = createGauntletsMeta({
    displayName = "Stone Gauntlets",
    description = "Punch rapidly to deal more damage with combos. Downgrades to Wood Gauntlets upon death.",
    damage = 20,
    image = images.weapons.gauntlets.stone_gauntlets_image,
    replaces = { ItemType.WOOD_GAUNTLETS }
})
t7[ItemType.IRON_GAUNTLETS] = createGauntletsMeta({
    displayName = "Iron Gauntlets",
    description = "Punch rapidly to deal more damage with combos. Downgrades to Stone Gauntlets upon death.",
    damage = 24,
    image = images.weapons.gauntlets.iron_gauntlets_image,
    replaces = {
        ItemType.WOOD_GAUNTLETS,
        ItemType.STONE_GAUNTLETS
    }
})
t7[ItemType.DIAMOND_GAUNTLETS] = createGauntletsMeta({
    displayName = "Diamond Gauntlets",
    description = "Punch rapidly to deal more damage with combos. Downgrades to Iron Gauntlets upon death.",
    damage = 34,
    image = images.weapons.gauntlets.diamond_gauntlets_image,
    replaces = {
        ItemType.WOOD_GAUNTLETS,
        ItemType.STONE_GAUNTLETS,
        ItemType.IRON_GAUNTLETS
    }
})
t7[ItemType.MYTHIC_GAUNTLETS_PLAIN] = createGauntletsMeta({
    displayName = "Warfist",
    damage = 45,
    description = "The Warfists have a charged attack that breaks blocks and damages enemies in front of you. Downgrades to Diamond Gauntlets upon death.",
    image = images.weapons.gauntlets.mythic_gauntlets_image,
    replaces = {
        ItemType.WOOD_GAUNTLETS,
        ItemType.STONE_GAUNTLETS,
        ItemType.IRON_GAUNTLETS,
        ItemType.DIAMOND_GAUNTLETS
    },
    itemCatalog = {
        collection = ItemCatalogCollection.MYTHIC_WEAPON
    }
})
t7[ItemType.MYTHIC_GAUNTLETS] = createGauntletsMeta({
    displayName = "Warfists",
    damage = 45,
    description = "The Warfists have a charged attack that breaks blocks and damages enemies in front of you. Downgrades to Diamond Gauntlets upon death.",
    image = images.weapons.gauntlets.mythic_gauntlets_image,
    replaces = {
        ItemType.WOOD_GAUNTLETS,
        ItemType.STONE_GAUNTLETS,
        ItemType.IRON_GAUNTLETS,
        ItemType.DIAMOND_GAUNTLETS
    },
    itemCatalog = {
        collection = ItemCatalogCollection.MYTHIC_WEAPON
    }
})
t7[ItemType.FISHERMAN_WARFIST] = createGauntletsMeta({
    displayName = "Soaked Warfists",
    damage = 38,
    sharingDisabled = true,
    image = images.weapons.gauntlets.mythic_gauntlets_image,
    replaces = {
        ItemType.WOOD_GAUNTLETS,
        ItemType.STONE_GAUNTLETS,
        ItemType.IRON_GAUNTLETS,
        ItemType.DIAMOND_GAUNTLETS
    }
})
PINATA = ItemType.SPIDER_WEB
t8 = {
    displayName = "Spider Web",
    description = "When an enemy steps on the Spider Web trap they will be stunned and attacked by a spider.",
    image = images.blocks.spider_web.icon
}
t9 = {
    seeThrough = true,
    health = 1,
    maxPlaced = 7,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 8778
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "spider_web" }
t9.minecraftConversions = {
    {
        blockId = 8003
    }
}
t8.block = t9
t8.maxStackSize = {
    amount = 7
}
t7[PINATA] = t8
t7[ItemType.BLOCK_RADAR] = {
    displayName = "Block Radar",
    sharingDisabled = true,
    image = images.items.tools.block_radar_image
}
t7[ItemType.BLOCK_HUNT_COIN] = {
    displayName = "Coin",
    hotbarFillRight = true,
    keepOnDeath = true,
    sharingDisabled = true,
    displayNameColor = Color3.fromRGB(255, 209, 0),
    image = images.game_modes.block_hunt.block_hunt_coin_image,
    disableDroppingInQueues = { QueueType.BLOCK_HUNT }
}
PINATA = ItemType.BARREL
t8 = {
    displayName = "Barrel",
    footstepSound = BlockFootstepSound.WOOD
}
t9 = {
    breakType = BreakBlockDamageType.WOOD
}

function t9.createPlaceAudioPlayers() -- line: 8812
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 84
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.HAYBALE
t8 = {
    displayName = "Haybale",
    footstepSound = BlockFootstepSound.GRASS
}
t9 = {
    breakType = BreakBlockDamageType.DIRT
}

function t9.createPlaceAudioPlayers() -- line: 8828
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 170
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.PUMPKIN_BLOCK
t8 = {
    displayName = "Pumpkin Block",
    footstepSound = BlockFootstepSound.WOOD
}
t9 = {
    breakType = BreakBlockDamageType.WOOD
}

function t9.createPlaceAudioPlayers() -- line: 8844
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 86
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.BLOCK_HUNT_CHAMELEON_FRUIT] = {
    displayName = "Chameleon Fruit",
    removeFromCustoms = true,
    image = images.game_modes.block_hunt.block_hunt_chameleon_fruit_image,
    consumable = {
        consumeTime = 1
    },
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.HUNTERS_ECHO] = {
    displayName = "Hunter's Echo",
    description = "Emit a global echo that will briefly reveal all hiders",
    image = images.items.hunters_echo_image,
    consumable = {
        consumeTime = 2,
        cancelOnDamage = true,
        disableSoundRepeat = true,
        closeOnComplete = true,
        animationOverride = AnimationType.ZEN_HOVER,
        soundOverride = GameSound.SPIRIT_EFFECT
    }
}
t7[ItemType.WARLOCK_STAFF] = {
    displayName = "Warlock Staff",
    sharingDisabled = true,
    keepOnDeath = true,
    image = images.kits.warlock.warlock_staff_image,
    maxStackSize = {
        amount = 1
    },
    firstPerson = {
        scale = 0.7,
        verticalOffset = 0.6
    }
}
PINATA = ItemType.CURSED_COFFIN
t8 = {
    displayName = "Cursed Coffin",
    description = "A chilling chest. Place it down to embrace the night...and become a vampire.",
    image = images.items.cursed_coffin_image,
    footstepSound = BlockFootstepSound.WOOD
}
t9 = {
    blastProof = true,
    blastResistance = 1E+07,
    health = 25,
    seeThrough = true,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    maxPlaced = 1,
    breakType = BreakBlockDamageType.WOOD
}

function t9.createPlaceAudioPlayers() -- line: 8899
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.CURSED_COFFIN_PLACE)
end

function t9.createHitAudioPlayers() -- line: 8902
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "cursed-coffin" }
t8.block = t9
t8.itemCatalog = {
    collection = ItemCatalogCollection.HALLOWEEN_LUCKY_BLOCK
}
t7[PINATA] = t8
t7[ItemType.GRIMOIRE] = {
    displayName = "Grimoire",
    description = "An ancient tome of dark magic. Gain a long-term power and a temporary curse.",
    image = images.items.grimoire_image,
    consumable = {
        consumeTime = 1.5,
        animationOverride = AnimationType.BOOK_READ,
        soundOverride = GameSound.GRIMOIRE_CASTING
    },
    itemCatalog = {
        collection = ItemCatalogCollection.HALLOWEEN_LUCKY_BLOCK
    }
}
t7[ItemType.GROWING_HALLOWEEN_LUCKY_BLOCK] = {
    displayName = "Growing Halloween Lucky Block",
    block = {
        unbreakable = true,
        denyPlaceOn = true,
        seeThrough = true,
        collectionServiceTags = { "GrowingHalloweenLuckyBlock" },
        breakType = BreakBlockDamageType.DIRT
    }
}
PINATA = ItemType.HALLOWEEN_LUCKY_BLOCK
t8 = {
    displayName = "Halloween Lucky Block",
    image = images.events.halloween.halloween_lucky_block_image
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 15,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 8946
    -- upvalues: RandomUtil (copy), GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(RandomUtil.fromList(GameSound.HALLOWEEN_LUCKY_BLOCK_HIT_1, GameSound.HALLOWEEN_LUCKY_BLOCK_HIT_2, GameSound.HALLOWEEN_LUCKY_BLOCK_HIT_3))
end

t9.greedyMesh = {
    textures = {}
}
t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 2
        }
    },
    categories = { LuckyBlockCategory.HALLOWEEN }
}
t9.collectionServiceTags = { "HalloweenLuckyBlock" }
t8.block = t9
t7[PINATA] = t8
t7[ItemType.FLYING_BROOM_DEPLOY] = {
    displayName = "Flying Broom",
    description = "Clean up the skies with a flying broom!",
    image = images.items.deployables.flying_broom_deploy_image,
    consumable = {
        consumeTime = 1,
        soundOverride = "None",
        disableAnimation = true
    },
    itemCatalog = {
        collection = ItemCatalogCollection.HALLOWEEN_LUCKY_BLOCK
    }
}
t7[ItemType.GHOST_ORB] = {
    displayName = "Ghost Orb",
    description = "A spectral orb that when hurled, turns players ghostly, making them float!",
    image = images.weapons.ghost_orb_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.4,
        projectileType = function() -- projectileType | line: 8982
            return "ghost_orb"
        end,
        ammoItemTypes = { ItemType.GHOST_ORB },
        launchSound = { GameSound.SWORD_SWING_1 }
    },
    itemCatalog = {
        collection = ItemCatalogCollection.HALLOWEEN_LUCKY_BLOCK
    }
}
PINATA = ItemType.LIGHTNING_COIL
t8 = {
    displayName = "Frankenstein Lightning Coil",
    description = "Shocking for all players!",
    image = images.items.lightning_coil_image
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 9002
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.health = FrankensteinCurseBalance.LIGHTNING_COIL_HEALTH
t9.minecraftConversions = {
    {
        blockId = 8028
    }
}
t8.block = t9
t8.itemCatalog = {
    collection = ItemCatalogCollection.HALLOWEEN_LUCKY_BLOCK
}
t7[PINATA] = t8
PINATA = ItemType.BLOCK_KICKER_BOOT
t8 = {
    displayName = "Boot",
    sharingDisabled = true
}
t9 = {
    fireDelaySec = 0.5,
    minStrengthScalar = 0.5,
    walkSpeedMultiplier = 0.01
}

function t9.projectileType(_) -- line: 9019
    -- upvalues: ItemType (copy)
    return ItemType.BLOCK_KICKER_BLOCK
end

t9.maxStrengthChargeSec = BlockKickerKitBalance.KICK_BLOCK_CHARGE_TIME
t9.launchSound = { GameSound.NEW_BOW_FIRE }
t9.chargeBeginSound = { GameSound.BOW_DRAW }
t9.thirdPerson = {
    aimAnimation = AnimationType.BOW_AIM,
    fireAnimation = AnimationType.BOW_FIRE,
    drawAnimation = AnimationType.BOW_DRAW
}
t8.projectileSource = t9
t8.firstPerson = {
    verticalOffset = 0
}
t8.image = images.kits.block_kicker.block_kicker_boot_image
t7[PINATA] = t8
t7[ItemType.BLOCK_KICKER_BLOCK] = {
    displayName = "Block Kicker Block",
    hotbarFillRight = true,
    sharingDisabled = true,
    image = images.weapons.arrow.arrow_image
}
t7[ItemType.GATHER_BOT_BASIC] = {
    displayName = "Dimmy-X1",
    description = "A robot that locates diamonds and returns them to the team crate",
    sharingDisabled = true,
    enablePersonalChest = true,
    image = images.kits.steam_engineer.gather_bot_basic_image,
    consumable = {
        consumeTime = 1.8,
        walkSpeedMultiplier = 0,
        disableSoundRepeat = true,
        disableJump = true,
        animationOverride = AnimationType.GATHER_BOT_CONSTRUCTION,
        soundOverride = GameSound.GATHER_BOT_CONSTRUCTION
    }
}
t7[ItemType.GATHER_BOT_PRO] = {
    displayName = "Emmy-Z2",
    description = "A robot that locates emeralds and returns them to the personal crate",
    sharingDisabled = true,
    enablePersonalChest = true,
    image = images.kits.steam_engineer.gather_bot_pro_image,
    consumable = {
        consumeTime = 1.8,
        walkSpeedMultiplier = 0,
        disableSoundRepeat = true,
        disableJump = true,
        animationOverride = AnimationType.GATHER_BOT_CONSTRUCTION,
        soundOverride = GameSound.GATHER_BOT_CONSTRUCTION
    }
}
t7[ItemType.HEALING_SLIME] = {
    displayName = "Blessed Slime",
    description = "Restores teammate's missing health.",
    removeFromCustoms = true,
    image = images.kits.slime_tamer.healing_image
}
t7[ItemType.VOID_SLIME] = {
    displayName = "Void Slime",
    description = "Boosts damage of teammate.",
    removeFromCustoms = true,
    image = images.kits.slime_tamer.void_placeholder_icon
}
t7[ItemType.STICKY_SLIME] = {
    displayName = "Sticky Slime",
    description = "Attracts nearby resources with a chance to duplicate them.",
    removeFromCustoms = true,
    image = images.kits.slime_tamer.slime_buff_sticky_image
}
t7[ItemType.FROSTY_SLIME] = {
    displayName = "Frosty Slime",
    description = "Slows the movement speed of enemies hit by this teammate.",
    removeFromCustoms = true,
    image = images.kits.slime_tamer.frosty_slime_image
}
t7[ItemType.SLIME_TAMER_FLUTE] = {
    displayName = "Slime Tamer's Flute",
    description = "Used to direct slimes around.",
    sharingDisabled = true,
    image = images.kits.slime_tamer.slime_tamer_flute_image
}
t7[ItemType.DIAMOND_CAPTURE_BLOCK] = {
    displayName = "Diamond Capture Block",
    removeFromCustoms = true,
    block = {
        breakType = BreakBlockDamageType.STONE
    }
}
t7[ItemType.FROZEN_FORTRESS] = {
    displayName = "Frozen Fortress",
    image = images.weapons.frozen_fortress_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 9117
            return "frozen_fortress"
        end,
        ammoItemTypes = { ItemType.FROZEN_FORTRESS },
        launchSound = { GameSound.SWORD_SWING_1 }
    }
}
t7[ItemType.HOT_CHOCOLATE] = {
    displayName = "Hot Chocolate",
    description = "Drink to gain protection from the snow!",
    image = images.items.potions.cold_resist_image,
    consumable = {
        consumeTime = 1,
        potion = true,
        soundOverride = RandomUtil.fromList(GameSound.HOT_CHOCOLATE_SIP_1, GameSound.HOT_CHOCOLATE_SIP_2, GameSound.HOT_CHOCOLATE_SIP_3)
    }
}
t7[ItemType.NINJA_CHAKRAM_1] = {
    displayName = "Stone Chakram",
    sharingDisabled = true,
    image = images.kits.ninja.ninja_chakram_1_image,
    projectileSource = {
        fireDelaySec = 0.4,
        walkSpeedMultiplier = 1,
        projectileType = function() -- projectileType | line: 9142
            return "ninja_chakram_1"
        end,
        maxStrengthChargeSec = NinjaKitBalance.CHAKRAM_TIME_TO_FULL_CHARGE,
        minStrengthScalar = NinjaKitBalance.CHAKRAM_VELOCITY_MIN / NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        firstPerson = {
            aimAnimation = AnimationType.FP_LASSO_CHARGE,
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.NINJA_CHAKRAM_2] = {
    displayName = "Iron Chakram",
    sharingDisabled = true,
    image = images.kits.ninja.ninja_chakram_2_image,
    projectileSource = {
        fireDelaySec = 0.4,
        walkSpeedMultiplier = 1,
        projectileType = function() -- projectileType | line: 9160
            return "ninja_chakram_2"
        end,
        maxStrengthChargeSec = NinjaKitBalance.CHAKRAM_TIME_TO_FULL_CHARGE,
        minStrengthScalar = NinjaKitBalance.CHAKRAM_VELOCITY_MIN / NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        firstPerson = {
            aimAnimation = AnimationType.FP_LASSO_CHARGE,
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.NINJA_CHAKRAM_3] = {
    displayName = "Diamond Chakram",
    sharingDisabled = true,
    image = images.kits.ninja.ninja_chakram_3_image,
    projectileSource = {
        fireDelaySec = 0.4,
        walkSpeedMultiplier = 1,
        projectileType = function() -- projectileType | line: 9178
            return "ninja_chakram_3"
        end,
        maxStrengthChargeSec = NinjaKitBalance.CHAKRAM_TIME_TO_FULL_CHARGE,
        minStrengthScalar = NinjaKitBalance.CHAKRAM_VELOCITY_MIN / NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        firstPerson = {
            aimAnimation = AnimationType.FP_LASSO_CHARGE,
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.NINJA_CHAKRAM_4] = {
    displayName = "Emerald Chakram",
    sharingDisabled = true,
    image = images.kits.ninja.ninja_chakram_4_image,
    projectileSource = {
        fireDelaySec = 0.4,
        walkSpeedMultiplier = 1,
        projectileType = function() -- projectileType | line: 9196
            return "ninja_chakram_4"
        end,
        maxStrengthChargeSec = NinjaKitBalance.CHAKRAM_TIME_TO_FULL_CHARGE,
        minStrengthScalar = NinjaKitBalance.CHAKRAM_VELOCITY_MIN / NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        firstPerson = {
            aimAnimation = AnimationType.FP_LASSO_CHARGE,
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.BANANARANG] = {
    displayName = "Bananarang",
    sharingDisabled = true,
    description = "Go bananas with this bundle of boomerangs!",
    image = images.weapons.bananarang_image,
    projectileSource = {
        fireDelaySec = 0.3,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 1,
        projectileType = function() -- projectileType | line: 9215
            return "bananarang"
        end,
        firstPerson = {
            aimAnimation = AnimationType.FP_LASSO_CHARGE,
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    },
    tierUpgradeElements = {
        {
            tierDescription = { "Increased damage" }
        },
        {
            tierDescription = { "Can now throw 2 bananarangs at a time" }
        },
        {
            tierDescription = { "Increased damage", "Increased knockback" }
        }
    }
}
t7[ItemType.BED_GADGET] = {
    displayName = "Bed Gadget",
    description = "Used to create a bed at its position.",
    gadget = true,
    image = images.items.bed_gadget_image,
    block = {
        breakableOnlyByHosts = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 9003
            }
        },
        collectionServiceTags = { "CreativeGadget" }
    }
}
t7[ItemType.SPAWN_GADGET] = {
    displayName = "Team Spawn Gadget",
    description = "Used to set a team spawn location at its position.",
    gadget = true,
    image = images.items.bed_gadget_image,
    block = {
        breakableOnlyByHosts = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 9004
            }
        },
        collectionServiceTags = { "CreativeGadget" }
    }
}
t7[ItemType.GLOBAL_GENERATOR_GADGET] = {
    displayName = "Global Generator Gadget",
    description = "Used to create a global generator above its position.",
    gadget = true,
    image = images.items.bed_gadget_image,
    block = {
        breakableOnlyByHosts = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 9005
            }
        },
        collectionServiceTags = { "CreativeGadget" }
    }
}
t7[ItemType.TEAM_GENERATOR_GADGET] = {
    displayName = "Team Generator Gadget",
    description = "Used to create a team generator above its position.",
    gadget = true,
    image = images.items.bed_gadget_image,
    block = {
        breakableOnlyByHosts = true,
        breakType = BreakBlockDamageType.STONE,
        minecraftConversions = {
            {
                blockId = 9006
            }
        },
        collectionServiceTags = { "CreativeGadget" }
    }
}
t7[ItemType.HEALING_FOUNTAIN] = {
    displayName = "Healing Fountain",
    block = {
        noSuffocation = true,
        unbreakable = true,
        health = 9999,
        blastProof = true,
        breakType = BreakBlockDamageType.STONE,
        collectionServiceTags = { "HealingFountain" }
    }
}
t7[ItemType.HEALING_TURRET] = {
    displayName = "Healing Fountain",
    image = images.kits.vesta.heal_banner_image,
    block = {
        noSuffocation = true,
        health = 100,
        breakType = BreakBlockDamageType.STONE,
        collectionServiceTags = { "HealingTurret" }
    }
}
PINATA = ItemType.TARGET_DUMMY_TIER_1
t8 = {
    displayName = "Iron Defender",
    description = "",
    sharingDisabled = true,
    image = images.items.target_dummy.target_dummy_tier_1_image,
    maxStackSize = {
        amount = 1
    }
}
t9 = {
    seeThrough = true,
    disableInventoryPickup = true,
    health = 100,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 9325
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "target-dummy-block" }
t9.minecraftConversions = {
    {
        blockId = 8029
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.TARGET_DUMMY_TIER_2
t8 = {
    displayName = "Diamond Defender",
    description = "",
    sharingDisabled = true,
    image = images.items.target_dummy.target_dummy_tier_2_image,
    maxStackSize = {
        amount = 1
    }
}
t9 = {
    seeThrough = true,
    disableInventoryPickup = true,
    health = 250,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 9347
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "target-dummy-block" }
t9.minecraftConversions = {
    {
        blockId = 8030
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.TARGET_DUMMY_TIER_3
t8 = {
    displayName = "Emerald Defender",
    description = "",
    sharingDisabled = true,
    image = images.items.target_dummy.target_dummy_tier_3_image,
    maxStackSize = {
        amount = 1
    }
}
t9 = {
    seeThrough = true,
    disableInventoryPickup = true,
    health = 300,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 9369
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "target-dummy-block" }
t9.minecraftConversions = {
    {
        blockId = 8031
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.TARGET_DUMMY_TIER_4
t8 = {
    displayName = "Enlightened Defender",
    description = "",
    sharingDisabled = true,
    image = images.items.target_dummy.target_dummy_tier_4_image,
    maxStackSize = {
        amount = 1
    }
}
t9 = {
    seeThrough = true,
    disableInventoryPickup = true,
    health = 350,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 9391
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

t9.collectionServiceTags = { "target-dummy-block" }
t9.minecraftConversions = {
    {
        blockId = 8032
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.SNOWBALL_LAUNCHER] = {
    displayName = "Snowball Launcher",
    description = "Launch snowballs that can slow or freeze enemies!",
    image = images.weapons.snowball_launcher_image,
    multiProjectileSource = {
        frozen_snowball = SnowballLauncherUtil.SnowballLauncherProjectile[SnowballLauncherMode.BASE],
        mega_frozen_snowball = SnowballLauncherUtil.SnowballLauncherProjectile[SnowballLauncherMode.POWER],
        spread_frozen_snowball = SnowballLauncherUtil.SnowballLauncherProjectile[SnowballLauncherMode.SPREAD],
        rapid_frozen_snowball = SnowballLauncherUtil.SnowballLauncherProjectile[SnowballLauncherMode.RAPID]
    },
    thirdPerson = {
        holdAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
    },
    firstPerson = {
        verticalOffset = 0
    },
    maxStackSize = {
        amount = 1
    }
}
PINATA = ItemType.FORGE_LUCKY_BLOCK
t8 = {
    displayName = "Forge Lucky Block"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 15,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 9428
    -- upvalues: RandomUtil (copy), GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(RandomUtil.fromList(GameSound.FORGE_HAMMER_1, GameSound.FORGE_HAMMER_2))
end

t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 2
        }
    },
    categories = { LuckyBlockCategory.FORGE }
}
t9.greedyMesh = {
    textures = {}
}
t9.collectionServiceTags = { "ForgeLuckyBlock" }
t8.block = t9
t7[PINATA] = t8
t7[ItemType.HERO_MAGICAL_GIRL_SCEPTER] = {
    displayName = "Hero's Magical Scepter",
    description = "Harness the power of the sun to deal explosive damage to foes!",
    image = images.items.magical_hero.hero_magical_girl_scepter_image,
    multiProjectileSource = {
        hero_magical_girl_scepter_projectile = {
            fireDelaySec = 1,
            minStrengthScalar = 1,
            multiShot = true,
            multiShotCount = 3,
            multiShotDelay = 0.1,
            multiShotChargeTime = 0.5,
            projectileType = function() -- projectileType | line: 9451
                return "hero_magical_girl_scepter_projectile"
            end,
            launchSound = {
                GameSound.HERO_SCEPTER_SHOT_1,
                GameSound.HERO_SCEPTER_SHOT_2,
                GameSound.HERO_SCEPTER_SHOT_3,
                GameSound.HERO_SCEPTER_SHOT_4
            }
        },
        hero_magical_girl_scepter_multi_projectile = {
            fireDelaySec = 1,
            minStrengthScalar = 1,
            multiShot = true,
            multiShotCount = 3,
            multiShotDelay = 0.1,
            multiShotChargeTime = 0.5,
            projectileType = function() -- projectileType | line: 9463
                return "hero_magical_girl_scepter_multi_projectile"
            end,
            launchSound = {
                GameSound.HERO_SCEPTER_SHOT_1,
                GameSound.HERO_SCEPTER_SHOT_2,
                GameSound.HERO_SCEPTER_SHOT_3,
                GameSound.HERO_SCEPTER_SHOT_4
            }
        }
    },
    firstPerson = {
        verticalOffset = 0
    },
    itemCatalog = {
        collection = ItemCatalogCollection.MAGICAL_HERO_LUCKY_BLOCK
    },
    tierUpgradeElements = {
        {
            tierDescription = { "+1 Projectile On Charged Attack (3 Total)" }
        },
        {
            tierDescription = { "Status Effects Can Now Stack", "3rd Stack Of Solar Flare Consumes Stacks", "Every 3rd Stack Causes An Explosion" }
        },
        {
            tierDescription = { "+2 Projectiles On Charged Attack (5 Total)" }
        }
    }
}
t7[ItemType.VILLAIN_MAGICAL_GIRL_SCEPTER] = {
    displayName = "Villain's Magical Scepter",
    description = "Command the darkness of the moon and poison your enemies!",
    image = images.items.magical_hero.villain_magical_girl_scepter_image,
    multiProjectileSource = {
        villain_magical_girl_scepter_projectile = {
            fireDelaySec = 1,
            minStrengthScalar = 1,
            multiShot = true,
            multiShotCount = 3,
            multiShotDelay = 0.1,
            multiShotChargeTime = 0.5,
            projectileType = function() -- projectileType | line: 9499
                return "villain_magical_girl_scepter_projectile"
            end,
            launchSound = {
                GameSound.VILLAIN_SCEPTER_SHOT_1,
                GameSound.VILLAIN_SCEPTER_SHOT_2,
                GameSound.VILLAIN_SCEPTER_SHOT_3,
                GameSound.VILLAIN_SCEPTER_SHOT_4
            }
        },
        villain_magical_girl_scepter_multi_projectile = {
            fireDelaySec = 1,
            minStrengthScalar = 1,
            multiShot = true,
            multiShotCount = 3,
            multiShotDelay = 0.1,
            multiShotChargeTime = 0.5,
            projectileType = function() -- projectileType | line: 9511
                return "villain_magical_girl_scepter_multi_projectile"
            end,
            launchSound = {
                GameSound.VILLAIN_SCEPTER_SHOT_1,
                GameSound.VILLAIN_SCEPTER_SHOT_2,
                GameSound.VILLAIN_SCEPTER_SHOT_3,
                GameSound.VILLAIN_SCEPTER_SHOT_4
            }
        }
    },
    firstPerson = {
        verticalOffset = 0
    },
    itemCatalog = {
        collection = ItemCatalogCollection.MAGICAL_HERO_LUCKY_BLOCK
    },
    tierUpgradeElements = {
        {
            tierDescription = { "+1 Projectile On Charged Attack (3 Total)" }
        },
        {
            tierDescription = { "Status Effects Can Now Stack", "3rd Stack Of Lunar Venom Consumes Stacks", "Consumed Stacks Deal Damage & Infect All Nearby Players" }
        },
        {
            tierDescription = { "+2 Projectiles On Charged Attack (5 Total)" }
        }
    }
}
t7[ItemType.DISCO_GRENADE] = {
    displayName = "Disco Grenade",
    description = "Dance Dance Dance",
    image = images.weapons.explosives.disco_grenade_image,
    maxStackSize = {
        amount = 5
    },
    projectileSource = {
        fireDelaySec = 0.3,
        projectileType = function() -- projectileType | line: 9549
            return "disco_grenade"
        end,
        ammoItemTypes = { ItemType.DISCO_GRENADE },
        launchSound = { GameSound.NEW_BOW_FIRE },
        firstPerson = {
            fireAnimation = AnimationType.GRENADE_THROW
        }
    }
}
PINATA = ItemType.FIREWORK_CRATE
t8 = {
    displayName = "Firework Crate",
    description = "Rain down fire on your enemies!",
    image = images.items.fireworks.firework_crate_image,
    footstepSound = BlockFootstepSound.SAND
}
t9 = {
    health = 1,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 9567
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.WOOL_BREAK)
end

t9.minecraftConversions = {
    {
        blockId = 8005
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.FIREWORK_ROCKET_LAUNCHER] = {
    displayName = "Firework Rocket Launcher",
    description = "",
    image = images.weapons.fireworks.firework_rocket_launcher_image,
    projectileSource = {
        fireDelaySec = 2.2,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        activeReload = true,
        projectileType = function() -- projectileType | line: 9582
            return "firework_rocket_missile"
        end,
        ammoItemTypes = { ItemType.FIREWORK_ROCKET_MISSILE },
        launchSound = { GameSound.FIREWORK_LAUNCH }
    }
}
t7[ItemType.FIREWORK_ROCKET_MISSILE] = {
    displayName = "Firework Rocket",
    hotbarFillRight = true,
    image = images.items.fireworks.firework_rocket_missile_image
}
PINATA = ItemType.NEW_YEARS_LUCKY_BLOCK_2024
t8 = {
    displayName = "New Years Lucky Block"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 15,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 9602
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.LUCKY_BLOCK_BREAK)
end

t9.collectionServiceTags = { "NewYearsLuckyBlock" }
t9.greedyMesh = {
    textures = {}
}
t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 2
        }
    },
    categories = { LuckyBlockCategory.NEW_YEARS }
}
t9.minecraftConversions = {
    {
        blockId = 12116
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.WORLD_GUARD_WAND] = {
    displayName = "World Guard Wand",
    sharingDisabled = true,
    image = images.items.world_edit.world_guard_wand_image,
    firstPerson = {
        verticalOffset = -0.8
    }
}
t7[ItemType.WORLD_EDIT_WAND] = {
    displayName = "World Edit Wand",
    sharingDisabled = true,
    image = images.items.world_edit.world_edit_wand_image,
    firstPerson = {
        verticalOffset = -0.8
    }
}
PINATA = ItemType.MAGICAL_HERO_LUCKY_BLOCK
t8 = {
    displayName = "Magical Hero Lucky Block"
}
t9 = {
    blastProof = true,
    disableInventoryPickup = true,
    health = 15,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 9644
    -- upvalues: RandomUtil (copy), GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(RandomUtil.fromList(GameSound.MAGICAL_HERO_LB_HIT_1, GameSound.MAGICAL_HERO_LB_HIT_2, GameSound.MAGICAL_HERO_LB_HIT_3))
end

t9.luckyBlock = {
    drops = {
        {
            luckMultiplier = 2
        }
    },
    categories = {
        LuckyBlockCategory.MAGICAL_HERO,
        LuckyBlockCategory.MAGICAL_VILLAIN
    }
}
t9.collectionServiceTags = { "MagicalHeroLuckyBlock" }
t9.minecraftConversions = {
    {
        blockId = 12117
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.HERO_PROTECTOR_WAND] = {
    displayName = "Hero's Protector Wand",
    description = "Grants you the power to cast heals and bubble barriers on your teammates!",
    image = images.items.magical_hero.hero_protector_wand_image,
    itemCatalog = {
        collection = ItemCatalogCollection.MAGICAL_HERO_LUCKY_BLOCK
    },
    tierUpgradeElements = {
        {
            tierDescription = { "Added Bubble Cast Ability", "Bubble Applies Knockback/Damage When Popped", "No Fall Damage Inside Bubble" }
        },
        {
            tierDescription = { "Heal Duration Increased", "Bubble Destroys Projectiles", "Pop Knockback/Damage Increased" }
        },
        {
            tierDescription = { "Heal Affects Nearby Teammates", "Bubble Deflects Projectiles", "Pop Knockback/Damage Increased" }
        }
    }
}
t7[ItemType.VILLAIN_PROTECTOR_WAND] = {
    displayName = "Villain's Protector Wand",
    description = "Grants you the power to cast heals and bubble barriers on yourself!",
    image = images.items.magical_hero.villain_protector_wand_image,
    itemCatalog = {
        collection = ItemCatalogCollection.MAGICAL_HERO_LUCKY_BLOCK
    },
    tierUpgradeElements = {
        {
            tierDescription = { "Added Bubble Cast Ability", "Bubble Applies Knockback/Damage When Popped", "No Fall Damage Inside Bubble" }
        },
        {
            tierDescription = { "Heal Duration Increased", "Bubble Destroys Projectiles", "Pop Knockback/Damage Increased" }
        },
        {
            tierDescription = { "Heal Affects Nearby Teammates", "Bubble Deflects Projectiles", "Pop Knockback/Damage Increased" }
        }
    }
}
t7[ItemType.HERO_MAGICAL_GIRL_RAPIER] = {
    displayName = "Hero's Magical Rapier",
    description = "Forged with a courageous heart. Deal critical damage to high health enemies. 'Give me the strength to face my fears!'",
    image = images.weapons.magical_hero.hero_magical_girl_rapier_image,
    sword = {
        damage = 44,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackRange = 12,
        attackSpeed = MagicalGirlRapierBalance.RAPIER_ATTACK_COOLDOWN,
        swingSounds = {}
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    itemCatalog = {
        collection = ItemCatalogCollection.MAGICAL_HERO_LUCKY_BLOCK
    },
    tierUpgradeElements = {
        {
            tierDescription = { "+2 Projectiles On Enhanced Attack" }
        },
        {
            tierDescription = { "Projectiles Can Now Critically Strike" }
        },
        {
            tierDescription = { "+2 Projectiles On Enhanced Attack" }
        }
    }
}
t7[ItemType.VILLAIN_MAGICAL_GIRL_RAPIER] = {
    displayName = "Villain's Magical Rapier",
    description = "A twisted blade borne of wrath and misery. Deal critical damage to low health enemies. 'They will see as much mercy as I once received...'",
    image = images.weapons.magical_hero.villain_magical_girl_rapier_image,
    sword = {
        damage = 44,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackRange = 12,
        attackSpeed = MagicalGirlRapierBalance.RAPIER_ATTACK_COOLDOWN,
        swingSounds = {}
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    itemCatalog = {
        collection = ItemCatalogCollection.MAGICAL_HERO_LUCKY_BLOCK
    },
    tierUpgradeElements = {
        {
            tierDescription = { "+2 Projectiles On Enhanced Attack" }
        },
        {
            tierDescription = { "Projectiles Can Now Critically Strike" }
        },
        {
            tierDescription = { "+2 Projectiles On Enhanced Attack" }
        }
    }
}
PINATA = ItemType.HERO_COMET_VOLLEY
t8 = {
    displayName = "Hero's Comet Volley",
    description = "Ascend to celestial heights before unleashing a volley of comets on the world below! Slain foes are converted into Diamond ore deposits.",
    image = images.items.magical_hero.hero_comet_volley_image,
    consumable = {
        consumeTime = 0.8,
        walkSpeedMultiplier = 0.5,
        soundOverride = "None"
    },
    itemCatalog = {
        collection = ItemCatalogCollection.MAGICAL_HERO_LUCKY_BLOCK
    }
}
t9 = {}

local t15 = {}

t15.tierDescription = {
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_1_COMET_COUNT) .. " Total Comets",
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_1_DAMAGE) .. " Damage Per Comet",
    "Low Yield Diamond Ore"
}
t9[1] = t15
t15 = {}
t15.tierDescription = {
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_2_COMET_COUNT) .. " Total Comets",
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_2_DAMAGE) .. " Damage Per Comet",
    "Medium Yield Diamond Ore"
}
t9[2] = t15
t15 = {}
t15.tierDescription = {
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_3_COMET_COUNT) .. " Total Comets",
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_3_DAMAGE) .. " Damage Per Comet",
    "High Yield Diamond Ore"
}
t9[3] = t15
t8.tierUpgradeElements = t9
t7[PINATA] = t8
PINATA = ItemType.VILLAIN_COMET_VOLLEY
t8 = {
    displayName = "Villain's Comet Volley",
    description = "Ascend to celestial heights before unleashing a volley of comets on the world below! Slain foes are converted into Emerald ore deposits.",
    image = images.items.magical_hero.villain_comet_volley_image,
    consumable = {
        consumeTime = 0.8,
        walkSpeedMultiplier = 0.5,
        soundOverride = "None"
    },
    itemCatalog = {
        collection = ItemCatalogCollection.MAGICAL_HERO_LUCKY_BLOCK
    }
}
t9 = {}
t15 = {}
t15.tierDescription = {
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_1_COMET_COUNT) .. " Total Comets",
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_1_DAMAGE) .. " Damage Per Comet",
    "Low Yield Emerald Ore"
}
t9[1] = t15
t15 = {}
t15.tierDescription = {
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_2_COMET_COUNT) .. " Total Comets",
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_2_DAMAGE) .. " Damage Per Comet",
    "Medium Yield Emerald Ore"
}
t9[2] = t15
t15 = {}
t15.tierDescription = {
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_3_COMET_COUNT) .. " Total Comets",
    tostring(CometVolleyConstants.COMET_VOLLEY_TIER_3_DAMAGE) .. " Damage Per Comet",
    "High Yield Emerald Ore"
}
t9[3] = t15
t8.tierUpgradeElements = t9
t7[PINATA] = t8
PINATA = ItemType.HERO_SCISSOR_SWORD
t8 = {
    displayName = "Hero's Scissor Sword",
    description = "Swords, like heroes, can be forged from anything! Land combo hits to increase your attack speed.",
    image = images.weapons.magical_hero.hero_scissor_sword_image
}
t9 = {
    skipSwingEffects = true,
    damage = ScissorSwordBalance.ATTACK_DAMAGE,
    attackSpeed = ScissorSwordBalance.BASE_ATTACK_SPEED_SEC
}
t15 = {
    showHoldProgressAfterSec = 0.25,
    fireAtFullCharge = true,
    ignoreEffectsOnFullyCharged = true,
    maxChargeTimeSec = ScissorSwordBalance.COMBO_STRIKE_CHARGE_TIME,
    minChargeTimeSec = ScissorSwordBalance.COMBO_STRIKE_CHARGE_TIME,
    attackCooldown = ScissorSwordBalance.COMBO_STRIKE_COOLDOWN_SEC,
    walkSpeedModifier = {
        delay = 0.25,
        multiplier = ScissorSwordBalance.COMBO_STRIKE_WALKSPEED_MULTIPLIER
    },
    chargingEffects = {
        sound = GameSound.SCISSOR_SWORD_CHARGE_UP
    },
    chargedSwingAnimations = { AnimationType.SCISSOR_SWORD_COMBO_STRIKE },
    chargedSwingSounds = {
        GameSound.SCISSOR_SWORD_SLASH_FAST_HERO,
        GameSound.SCISSOR_SWORD_SLASH_FAST_HERO,
        GameSound.SCISSOR_SWORD_SLASH_SLOW_HERO
    }
}

function t15.enableCondition(p27) -- line: 9833
    -- upvalues: ItemUpgradeTierAttr (copy), GetAttribute (copy)
    local v20 = GetAttribute(p27.tool, ItemUpgradeTierAttr)

    if v20 == nil then
        v20 = 0
    end

    return v20 > 1
end

t9.chargedAttack = t15
t8.sword = t9
t8.firstPerson = {
    scale = 0.8,
    verticalOffset = -1.2
}
t8.itemCatalog = {
    collection = ItemCatalogCollection.MAGICAL_HERO_LUCKY_BLOCK
}
t8.tierUpgradeElements = {
    {
        tierDescription = { "Gain a sharpened status on successful hits." }
    },
    {
        tierDescription = { "Unlock charged attack, performing a 3-strike combo." }
    },
    {
        tierDescription = { "A well-time sword swing can now cut projectiles." }
    }
}
t7[PINATA] = t8
PINATA = ItemType.VILLAIN_SCISSOR_SWORD
t8 = {
    displayName = "Villain's Scissor Sword",
    description = "Swords, like villains, can come from anywhere! Land combo hits to increase your attack speed.",
    image = images.weapons.magical_hero.villain_scissor_sword_image
}
t9 = {
    skipSwingEffects = true,
    damage = ScissorSwordBalance.ATTACK_DAMAGE,
    attackSpeed = ScissorSwordBalance.BASE_ATTACK_SPEED_SEC
}
t15 = {
    showHoldProgressAfterSec = 0.25,
    fireAtFullCharge = true,
    maxChargeTimeSec = ScissorSwordBalance.COMBO_STRIKE_CHARGE_TIME,
    minChargeTimeSec = ScissorSwordBalance.COMBO_STRIKE_CHARGE_TIME,
    attackCooldown = ScissorSwordBalance.COMBO_STRIKE_COOLDOWN_SEC,
    walkSpeedModifier = {
        delay = 0.25,
        multiplier = ScissorSwordBalance.COMBO_STRIKE_WALKSPEED_MULTIPLIER
    },
    chargingEffects = {
        sound = GameSound.SCISSOR_SWORD_CHARGE_UP
    },
    chargedSwingAnimations = { AnimationType.SCISSOR_SWORD_COMBO_STRIKE },
    chargedSwingSounds = {
        GameSound.SCISSOR_SWORD_SLASH_FAST_VILLAIN,
        GameSound.SCISSOR_SWORD_SLASH_FAST_VILLAIN,
        GameSound.SCISSOR_SWORD_SLASH_SLOW_VILLAIN
    }
}

function t15.enableCondition(p28) -- line: 9884
    -- upvalues: ItemUpgradeTierAttr (copy), GetAttribute (copy)
    local v21 = GetAttribute(p28.tool, ItemUpgradeTierAttr)

    if v21 == nil then
        v21 = 0
    end

    return v21 > 1
end

t9.chargedAttack = t15
t8.sword = t9
t8.firstPerson = {
    scale = 0.8,
    verticalOffset = -1.2
}
t8.tierUpgradeElements = {
    {
        tierDescription = { "Apply the decay status on successful hits." }
    },
    {
        tierDescription = { "Unlock charged attack, performing a 3-strike combo." }
    },
    {
        tierDescription = { "The decay status now stacks, decreasing max health further." }
    }
}
t7[PINATA] = t8
t7[ItemType.FIRECRACKERS] = {
    displayName = "Firecrackers",
    description = "Celebrate the lunar new year with some firecrackers!",
    image = images.weapons.fireworks.firecrackers_image,
    projectileSource = {
        fireDelaySec = 1,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 9914
            return "firecrackers"
        end,
        ammoItemTypes = { ItemType.FIRECRACKERS },
        launchSound = { GameSound.FIREWORK_LAUNCH }
    },
    maxStackSize = {
        amount = 3
    }
}
t7[ItemType.DRAGON_MORTAR] = {
    displayName = "Dragon Mortar",
    description = "Launch a festive dragon rocket to deal damage in an area!",
    image = images.items.mortar.dragon_mortar
}
t7[ItemType.BLUE_TILE] = {
    displayName = "Blue Tile",
    footstepSound = BlockFootstepSound.STONE,
    block = {
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = {
            {
                blockId = 22,
                blockData = 0
            }
        }
    }
}
t7[ItemType.HEALTH_DROP] = {
    displayName = "Health Drop"
}
t7[ItemType.MENDING_CANOPY_STAFF_TIER_1] = {
    displayName = "Mending Canopy I",
    description = "When the sun shine, we shine together!",
    sharingDisabled = true,
    image = images.kits.nyoka.mending_canopy_staff_tier_1_image,
    firstPerson = {
        scale = 0.5
    }
}
t7[ItemType.MENDING_CANOPY_STAFF_TIER_2] = {
    displayName = "Mending Canopy II",
    description = "When the sun shine, we shine together! Now with knockback!",
    sharingDisabled = true,
    image = images.kits.nyoka.mending_canopy_staff_tier_2_image,
    firstPerson = {
        scale = 0.5
    },
    replaces = { ItemType.MENDING_CANOPY_STAFF_TIER_1 }
}
t7[ItemType.MENDING_CANOPY_STAFF_TIER_3] = {
    displayName = "Mending Canopy III",
    description = "When the sun shine, we shine together! Now with Overcharge!",
    sharingDisabled = true,
    image = images.kits.nyoka.mending_canopy_staff_tier_3_image,
    firstPerson = {
        scale = 0.5
    },
    replaces = { ItemType.MENDING_CANOPY_STAFF_TIER_2 }
}
t7[ItemType.TINKER_WOOD_CHAINSAW] = {
    displayName = "Wood Chainsaw",
    sharingDisabled = true,
    image = BedwarsImageId.WOOD_CHAINSAW,
    sword = {
        damage = 10,
        attackSpeed = 0.35,
        respectAttackSpeedForEffects = true,
        attackRange = 5 * BLOCK_SIZE + 2
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.TINKER_IRON_CHAINSAW] = {
    displayName = "Iron Chainsaw",
    sharingDisabled = true,
    image = BedwarsImageId.IRON_CHAINSAW,
    sword = {
        damage = 20,
        attackSpeed = 0.35,
        attackRange = 5 * BLOCK_SIZE + 2
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    replaces = { ItemType.TINKER_WOOD_CHAINSAW }
}
t7[ItemType.TINKER_DIAMOND_CHAINSAW] = {
    displayName = "Diamond Chainsaw",
    sharingDisabled = true,
    image = BedwarsImageId.DIAMOND_CHAINSAW,
    sword = {
        damage = 20,
        attackSpeed = 0.35,
        attackRange = 5 * BLOCK_SIZE + 2
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    replaces = { ItemType.TINKER_IRON_CHAINSAW }
}
t7[ItemType.TINKER_EMERALD_CHAINSAW] = {
    displayName = "Emerald Chainsaw",
    sharingDisabled = true,
    image = BedwarsImageId.EMERALD_CHAINSAW,
    sword = {
        damage = 20,
        attackSpeed = 0.35,
        attackRange = 5 * BLOCK_SIZE + 2
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    replaces = { ItemType.TINKER_DIAMOND_CHAINSAW }
}
t7[ItemType.TINKER_VOID_CHAINSAW] = {
    displayName = "Void Chainsaw",
    sharingDisabled = true,
    image = BedwarsImageId.VOID_CHAINSAW,
    sword = {
        damage = 20,
        attackSpeed = 0.35,
        attackRange = 5 * BLOCK_SIZE + 2
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    replaces = { ItemType.TINKER_EMERALD_CHAINSAW }
}
t7[ItemType.TINKER_IRON_MECH_UPGRADE] = {
    displayName = "Iron Mech Upgrade",
    sharingDisabled = true,
    image = BedwarsImageId.IRON_TINKER_MECH
}
t7[ItemType.TINKER_DIAMOND_MECH_UPGRADE] = {
    displayName = "Diamond Mech Upgrade",
    description = "Unlocks Self-Destruct ability",
    sharingDisabled = true,
    image = BedwarsImageId.DIAMOND_TINKER_MECH
}
t7[ItemType.TINKER_EMERALD_MECH_UPGRADE] = {
    displayName = "Emerald Mech Upgrade",
    description = "Increases strength of Self-Destruct",
    sharingDisabled = true,
    image = BedwarsImageId.EMERALD_TINKER_MECH
}
t7[ItemType.TINKER_VOID_MECH_UPGRADE] = {
    displayName = "Void Mech Upgrade",
    description = "Reduces incoming projectile damage and knockback",
    sharingDisabled = true,
    image = BedwarsImageId.VOID_TINKER_MECH
}
t7[ItemType.SPEED_BOOST] = {
    displayName = "Speed Boost"
}
PINATA = ItemType.EGG_BLOCK
t8 = {
    displayName = "Collectable Egg",
    image = images.items.carrots.carrot_image
}
t9 = {
    disableInventoryPickup = true,
    unbreakable = true,
    denyPlaceOn = true,
    seeThrough = true,
    flammable = true,
    flameSpreadStopChance = 0.4,
    disableFlamableByTeammates = true,
    breakType = BreakBlockDamageType.WOOD
}

function t9.createPlaceAudioPlayers() -- line: 10088
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.CHICKEN_EGG_CRACK)
end

t9.minecraftConversions = {
    {
        blockId = 8424
    }
}
t9.collectionServiceTags = { "egg-block" }
t8.block = t9
t7[PINATA] = t8
t7[ItemType.COLLECTED_EGG] = {
    displayName = "Egg",
    description = "Bring back to your base!",
    sharingDisabled = true,
    image = images.kits.taliyah.chicken_egg_image
}
t7[ItemType.NEST_DEPOSIT_BLOCK] = {
    displayName = "Nest Deposit Zone",
    block = {
        breakType = BreakBlockDamageType.WOOL,
        collectionServiceTags = { "NestDepositBlock" }
    }
}
t7[ItemType.CLUSTER_BOMB] = {
    displayName = "Cluster Bomb",
    sharingDisabled = true,
    image = images.kits.agni.cluster_bomb_image,
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 10118
            return "cluster_bomb"
        end,
        ammoItemTypes = { ItemType.CLUSTER_BOMB },
        launchSound = { GameSound.SWORD_SWING_1 }
    },
    maxStackSize = {
        amount = AgniKitUtil.MAX_CLUSTER_NADE_SIZE
    }
}
t7[ItemType.IRON_CHICKEN_NEST] = {
    displayName = "Iron Nest",
    image = images.items.chicken_nest.iron_chicken_nest_image
}
t7[ItemType.DIAMOND_CHICKEN_NEST] = {
    displayName = "Diamond Nest",
    image = images.items.chicken_nest.diamond_chicken_nest_image
}
t7[ItemType.EMERALD_CHICKEN_NEST] = {
    displayName = "Emerald Nest",
    image = images.items.chicken_nest.emerald_chicken_nest_image
}
t7[ItemType.VOID_CHICKEN_INCUBATOR] = {
    displayName = "Void Nest",
    image = images.kits.taliyah.items.void_chicken_incubator_image
}
t7[ItemType.STYX_ENTRANCE_PORTAL] = {
    displayName = "Confluence Portal",
    keepOnDeath = true,
    sharingDisabled = true,
    image = images.weapons.lasso.lasso_hook_image,
    block = {
        unbreakableByTeammates = true,
        seeThrough = true,
        health = 30,
        maxPlaced = 1,
        disableEnemyInventoryPickup = true,
        instantBreakByOwner = true,
        breakType = BreakBlockDamageType.STONE,
        collectionServiceTags = { "styx-entrance-portal" }
    }
}
t7[ItemType.STYX_EXIT_PORTAL] = {
    displayName = "Confluence Portal",
    sharingDisabled = true,
    image = images.weapons.lasso.lasso_hook_image,
    block = {
        unbreakableByTeammates = true,
        seeThrough = true,
        health = 30,
        disableEnemyInventoryPickup = true,
        disableInventoryPickup = true,
        breakType = BreakBlockDamageType.STONE,
        collectionServiceTags = { "styx-exit-portal" }
    }
}
t7[ItemType.NOCTIUM_BLADE] = {
    displayName = "Noctium Blade I",
    description = "A blade forged from the powerful void metal, Noctium.",
    sharingDisabled = true,
    image = images.weapons.noctium_blade.noctium_blade_image,
    sword = {
        damage = 22,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN + 0.05
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.NOCTIUM_BLADE_2] = {
    displayName = "Noctium Blade II",
    description = "A blade forged from the powerful void metal, Noctium.",
    sharingDisabled = true,
    image = images.weapons.noctium_blade.noctium_blade_2_image,
    sword = {
        damage = 27,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN + 0.05
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.NOCTIUM_BLADE_3] = {
    displayName = "Noctium Blade III",
    description = "A blade forged from the powerful void metal, Noctium.",
    sharingDisabled = true,
    image = images.weapons.noctium_blade.noctium_blade_3_image,
    sword = {
        damage = 33,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN + 0.05
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.NOCTIUM_BLADE_4] = {
    displayName = "Noctium Blade IV",
    description = "A blade forged from the powerful void metal, Noctium.",
    sharingDisabled = true,
    image = images.weapons.noctium_blade.noctium_blade_4_image,
    sword = {
        damage = 47,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN + 0.05
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.WOOD_CHAINSAW] = {
    displayName = "FP Wood Chainsaw"
}
t7[ItemType.IRON_CHAINSAW] = {
    displayName = "FP Iron Chainsaw"
}
t7[ItemType.DIAMOND_CHAINSAW] = {
    displayName = "FP Diamond Chainsaw"
}
t7[ItemType.EMERALD_CHAINSAW] = {
    displayName = "FP Emerald Chainsaw"
}
t7[ItemType.VOID_CHAINSAW] = {
    displayName = "FP Void Chainsaw"
}
t7[ItemType.TINKERS_WRENCH] = {
    displayName = "Tinker's Wrench",
    description = "Deals a small amount of damage",
    sharingDisabled = true,
    image = images.kits.tinker.abilities.repair_tool_image,
    sword = {
        damage = 20,
        attackSpeed = 0.35
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.BROKEN_ALTAR_BLOCK] = {
    displayName = "Broken Altar",
    block = {
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "broken-altar-block" }
    }
}
t7[ItemType.ALTAR_BLOCK_ONE] = {
    displayName = "Altar",
    image = BedwarsImageId.ENCHANTING_TABLE,
    block = {
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "altar-block" }
    }
}
t7[ItemType.ALTAR_BLOCK_TWO] = {
    displayName = "Altar",
    image = BedwarsImageId.ENCHANTING_TABLE,
    block = {
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "altar-block" }
    }
}
t7[ItemType.ALTAR_BLOCK_THREE] = {
    displayName = "Altar",
    image = BedwarsImageId.ENCHANTING_TABLE,
    block = {
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "altar-block" }
    }
}
t7[ItemType.ANGEL_WINGS] = {
    displayName = "Angel Wings",
    description = "Magical pair of wings.",
    sharingDisabled = true,
    removeFromCustoms = true,
    image = images.kits.angel.angel_wings_item_icon,
    backpack = {}
}
PINATA = ItemType.VOID_TELEPORT_PORTAL
t8 = {
    displayName = "Teleport Block",
    image = BedwarsImageId.VOID_TELEPORT_PORTAL
}
t9 = {
    seeThrough = true,
    health = 8,
    denyPlaceOn = true,
    maxPlaced = 2,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 10314
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "void_teleport_portal" }
t9.minecraftConversions = {
    {
        blockId = 8002
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.LASSO_HOOK] = {
    displayName = "Lasso Hook",
    image = images.weapons.lasso.lasso_hook_image,
    block = {
        seeThrough = true,
        health = 50,
        disableEnemyInventoryPickup = true,
        unbreakable = true,
        breakType = BreakBlockDamageType.STONE,
        collectionServiceTags = { "lasso-hook-block" }
    }
}
t7[ItemType.LASSO_COIN] = {
    displayName = "Coin",
    hotbarFillRight = true,
    keepOnDeath = true,
    sharingDisabled = true,
    displayNameColor = Color3.fromRGB(255, 209, 0),
    image = images.game_modes.block_hunt.block_hunt_coin_image,
    disableDroppingInQueues = { QueueType.LASSO_WARS }
}
t7[ItemType.PARTY_HAT_LAUNCHER] = {
    displayName = "Party Hat Launcher",
    description = "",
    image = BedwarsImageId.PARTY_HAT_LAUNCHER,
    projectileSource = {
        fireDelaySec = 2.2,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        activeReload = true,
        projectileType = function() -- projectileType | line: 10354
            return "party_hat_missile"
        end,
        ammoItemTypes = { ItemType.PARTY_HAT_MISSILE },
        launchSound = { GameSound.FIREWORK_LAUNCH }
    }
}
t7[ItemType.PARTY_HAT_MISSILE] = {
    displayName = "Hat Missile",
    hotbarFillRight = true,
    image = BedwarsImageId.PARTY_HAT_MISSILE
}
t7[ItemType.SURVIVAL_CRATE] = {
    displayName = "Crate",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        breakType = BreakBlockDamageType.WOOD
    }
}
t7[ItemType.TITAN_HEAL_TOTEM] = {
    displayName = "Heal Totem",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        breakType = BreakBlockDamageType.WOOD
    }
}
t7[ItemType.MULTI_BREAK_TOOL] = {
    displayName = "Handheld Drill",
    description = "An all-purpose break tool",
    disableFirstPersonWalkAnimation = true,
    sharingDisabled = true,
    image = images.items.tools.multi_break_tool_image,
    breakBlock = {
        [BreakBlockDamageType.STONE] = 20,
        [BreakBlockDamageType.WOOL] = 5,
        [BreakBlockDamageType.WOOD] = 2
    },
    breakBlockSwingAnimationOverride = AnimationType.FLAMETHROWER_USE,
    breakBlockSoundOverride = {
        [BreakBlockDamageType.STONE] = {
            GameSound.MULTI_BREAK_TOOL_STONE_BREAK_1,
            GameSound.MULTI_BREAK_TOOL_STONE_BREAK_2,
            GameSound.MULTI_BREAK_TOOL_STONE_BREAK_3,
            GameSound.MULTI_BREAK_TOOL_STONE_BREAK_4
        },
        [BreakBlockDamageType.WOOL] = {
            GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_1,
            GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_2,
            GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_3,
            GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_4
        },
        [BreakBlockDamageType.WOOD] = {
            GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_1,
            GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_2,
            GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_3,
            GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_4
        }
    },
    firstPerson = {
        verticalOffset = 1,
        holdAnimation = AnimationType.FLAMETHROWER_IDLE
    }
}
t7[ItemType.FIRE_3_ENCHANT] = {
    displayName = "Element of Fire",
    description = "Give you the fire enchant, lasts 180 seconds",
    image = BedwarsImageId.FIRE_ENCHANT,
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.BERSERKER_3_ENCHANT] = {
    displayName = "Heart of Berserker",
    description = "Give you the berserker enchant, lasts 180 seconds",
    image = BedwarsImageId.BERSERKER_ENCHANT,
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.STATIC_3_ENCHANT] = {
    displayName = "Element of Static",
    description = "Give you the static enchant, lasts 180 seconds",
    image = BedwarsImageId.STATIC_ENCHANT,
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.CRITICAL_STRIKE_3_ENCHANT] = {
    displayName = "Criticle Strike",
    description = "Give you the Critical Strike enchant, lasts 180 seconds",
    image = BedwarsImageId.CRITICAL_STRIKE_ENCHANT,
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.HARPOON] = {
    displayName = "Trident",
    description = "Throw at your target and quickly leap to them.",
    sharingDisabled = true,
    image = images.kits.harpoon.harpoon_image,
    projectileSource = {
        fireDelaySec = 8,
        projectileType = function(_) -- projectileType | line: 10444
            return "harpoon_projectile"
        end,
        blockingStatusEffects = { StatusEffectType.GROUNDED },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.JELLYFISH] = {
    displayName = "Jellyfish",
    sharingDisabled = true,
    image = images.kits.jellyfish.kill_feed_icon,
    placesBlock = {
        blockType = ItemType.JELLYFISH_BLOCK_SNAPPING
    }
}
t7[ItemType.JELLYFISH_BLOCK_SNAPPING] = {
    displayName = "Jellyfish Block Snapper",
    sharingDisabled = true,
    removeFromCustoms = true,
    block = {
        breakType = BreakBlockDamageType.STONE
    }
}
t7[ItemType.JELLYFISH_MOUNT_DEPLOY] = {
    displayName = "Jellyfish Mount",
    description = "Fly around on this wild jellyfish!",
    sharingDisabled = true,
    image = images.kits.jellyfish.jellyfish_mount_deploy_image,
    consumable = {
        consumeTime = 0.5,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.OASIS_VESSEL] = {
    displayName = "Oasis Vessel I",
    description = "Used to channel water",
    sharingDisabled = true,
    image = images.kits.oasis.oasis_vessel_image,
    firstPerson = {
        verticalOffset = 0.5
    }
}
t7[ItemType.OASIS_VESSEL_2] = {
    displayName = "Oasis Vessel II",
    description = "Used to channel water",
    sharingDisabled = true,
    image = images.kits.oasis.oasis_vessel_2_image,
    firstPerson = {
        verticalOffset = 0.5
    },
    replaces = { ItemType.OASIS_VESSEL }
}
t7[ItemType.OASIS_VESSEL_3] = {
    displayName = "Oasis Vessel III",
    description = "Used to channel water",
    sharingDisabled = true,
    image = images.kits.oasis.oasis_vessel_3_image,
    firstPerson = {
        verticalOffset = 0.5
    },
    replaces = { ItemType.OASIS_VESSEL_2 }
}
t7[ItemType.BEACHBALL] = {
    displayName = "Beach Ball",
    image = images.items.beachball_image,
    consumable = {
        consumeTime = 1,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.REAPER_SCYTHE] = {
    displayName = "Grim Reaper's Scythe",
    sharingDisabled = true,
    image = BedwarsImageId.REAPER_SCYTHE,
    sword = {
        damage = 0,
        attackSpeed = 1.5,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        swingAnimations = {
            AnimationType.SCYTHE_SLASH_1,
            AnimationType.SCYTHE_SLASH_2
        },
        firstPersonSwingAnimations = {
            AnimationType.SCYTHE_SLASH_1_FP,
            AnimationType.SCYTHE_SLASH_2_FP
        },
        idleAnimation = AnimationType.SCYTHE_HOLD
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.LOBBY_SPRING_PUNCH] = {
    displayName = "Punch Gun",
    description = "Yeet your enemies with a spring loaded punch!",
    sharingDisabled = true,
    removeFromCustoms = true,
    maxStackSize = {
        amount = 1
    },
    thirdPerson = {
        holdAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
    },
    image = images.locker.lobby_gadgets.spring_punch.lobby_spring_punch_image,
    firstPerson = {
        scale = 0.8
    }
}
t7[ItemType.CLOAK] = {
    displayName = "Cloak",
    description = "Move in shadow!",
    image = "",
    sharingDisabled = true,
    removeFromCustoms = true,
    backpack = {}
}
t7[ItemType.SHADOW_COIN] = {
    displayName = "Shadow Coin",
    sharingDisabled = true,
    keepOnDeath = true,
    image = images.kits.black_market_trader.items.shadow_coin_image
}
t7[ItemType.BLACK_MARKET_SHOP] = {
    displayName = "BLACK_MARKET_SHOP",
    sharingDisabled = true,
    block = {
        disableInventoryPickup = true,
        maxPlaced = 1,
        noSuffocation = true,
        unbreakableByTeammates = true,
        breakType = BreakBlockDamageType.STONE,
        collectionServiceTags = { "single-space-block" }
    }
}
t7[ItemType.BLACK_MARKET_REROLL_ITEMS] = {
    displayName = "Reroll Discounted Items",
    description = "Rerolls all of the below discounted items",
    sharingDisabled = true,
    image = BedwarsImageId.WORLD_EDIT_ROTATE,
    consumable = {
        consumeTime = 0.5,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.BLACK_MARKET_UPGRADE_1] = {
    displayName = "Black Market Upgrade 1",
    description = "Unlocks: (Serpent's Touch Potion), (Fury Potion)\nRandom Pool: +1 Items\nItem Discounts: 15%->20%",
    sharingDisabled = true,
    image = images.kits.black_market_trader.items.black_market_upgrade_1_image,
    consumable = {
        consumeTime = 0.5,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.BLACK_MARKET_UPGRADE_2] = {
    displayName = "Black Market Upgrade 2",
    description = "Unlocks: (Mini Shield Potion)\nRandom Pool: +1 Items",
    sharingDisabled = true,
    image = images.kits.black_market_trader.items.black_market_upgrade_1_image,
    consumable = {
        consumeTime = 0.5,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.BLACK_MARKET_UPGRADE_3] = {
    displayName = "Black Market Upgrade 3",
    description = "Unlocks: (Invis Potion)\nRandom Pool: +1 Items\nItem Discounts: 15%->20%",
    sharingDisabled = true,
    image = images.kits.black_market_trader.items.black_market_upgrade_1_image,
    consumable = {
        consumeTime = 0.5,
        soundOverride = "None",
        disableAnimation = true
    }
}
PINATA = ItemType.LIMESTONE
t8 = {
    displayName = "Limestone",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 10628
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {}
}
t9.minecraftConversions = {
    {
        blockId = 121
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.LIFE_BOW] = {
    displayName = "Life Bow",
    description = "Does not use arrows, instead consuming health when fired. Gain life force on successful hits.",
    sharingDisabled = true,
    projectileSource = {
        ammoItemTypes = nil,
        fireDelaySec = 0.6,
        maxStrengthChargeSec = 0.65,
        minStrengthScalar = 0.3333333333333333,
        walkSpeedMultiplier = 0.35,
        projectileType = function() -- projectileType | line: 10643
            return "life_arrow"
        end,
        launchSound = { GameSound.LIFE_BOW_SHOT },
        chargeBeginSound = { GameSound.BOW_DRAW },
        thirdPerson = {
            aimAnimation = AnimationType.BOW_AIM,
            fireAnimation = AnimationType.BOW_FIRE,
            drawAnimation = AnimationType.BOW_DRAW
        }
    },
    firstPerson = {
        verticalOffset = 0
    },
    image = images.kits.nazar.life_bow_image
}
t7[ItemType.LIFE_CROSSBOW] = {
    displayName = "Life Crossbow",
    description = "Does not use arrows, instead consuming health when fired. Gain life force on successful hits.",
    sharingDisabled = true,
    projectileSource = {
        ammoItemTypes = nil,
        walkSpeedMultiplier = 0.35,
        projectileType = function() -- projectileType | line: 10669
            return "life_crossbow_arrow"
        end,
        fireDelaySec = BaseWeaponBalance.CROSSBOW_FIRE_DELAY,
        launchSound = { GameSound.LIFE_BOW_SHOT },
        reload = {
            reloadSound = { GameSound.CROSSBOW_RELOAD }
        },
        firstPerson = {
            aimAnimation = AnimationType.FP_CROSSBOW_AIM,
            fireAnimation = AnimationType.FP_CROSSBOW_FIRE
        },
        thirdPerson = {
            aimAnimation = AnimationType.CROSSBOW_AIM,
            fireAnimation = AnimationType.CROSSBOW_FIRE
        }
    },
    replaces = { ItemType.LIFE_BOW },
    image = images.kits.nazar.life_crossbow_image
}
t7[ItemType.LIFE_HEADHUNTER] = {
    displayName = "Life Headhunter",
    description = "Does not use arrows, instead consuming health when fired. Gain life force on successful hits.",
    sharingDisabled = true,
    projectileSource = {
        ammoItemTypes = nil,
        walkSpeedMultiplier = 0.35,
        projectileType = function() -- projectileType | line: 10696
            return "life_headhunter_arrow"
        end,
        fireDelaySec = BaseWeaponBalance.HEADHUNTER_FIRE_DELAY,
        launchSound = { GameSound.LIFE_HEADHUNTER_SHOT },
        reload = {
            reloadSound = { GameSound.CROSSBOW_RELOAD }
        },
        firstPerson = {
            aimAnimation = AnimationType.HEADHUNTER_AIM_FP,
            fireAnimation = AnimationType.HEADHUNTER_SHOOT_FP
        },
        thirdPerson = {
            aimAnimation = AnimationType.HEADHUNTER_AIM,
            fireAnimation = AnimationType.HEADHUNTER_SHOOT
        }
    },
    replaces = { ItemType.LIFE_CROSSBOW },
    image = images.kits.nazar.life_headhunter_image
}
t7[ItemType.SUMMONER_CLAW_1] = {
    displayName = "Summoner Claw I",
    sharingDisabled = true,
    keepOnDeath = true,
    actsAsSwordGroup = true,
    image = images.kits.summoner.summoner_claw_1_image,
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    cooldownId = CooldownId.SUMMONER_CLAW_ATTACK,
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.SUMMONER_CLAW_2] = {
    displayName = "Summoner Claw II",
    sharingDisabled = true,
    keepOnDeath = true,
    actsAsSwordGroup = true,
    image = images.kits.summoner.summoner_claw_2_image,
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    cooldownId = CooldownId.SUMMONER_CLAW_ATTACK,
    maxStackSize = {
        amount = 1
    },
    replaces = { ItemType.SUMMONER_CLAW_1 }
}
t7[ItemType.SUMMONER_CLAW_3] = {
    displayName = "Summoner Claw III",
    sharingDisabled = true,
    keepOnDeath = true,
    actsAsSwordGroup = true,
    image = images.kits.summoner.summoner_claw_3_image,
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    cooldownId = CooldownId.SUMMONER_CLAW_ATTACK,
    maxStackSize = {
        amount = 1
    },
    replaces = { ItemType.SUMMONER_CLAW_2 }
}
t7[ItemType.SUMMONER_CLAW_4] = {
    displayName = "Summoner Claw IV",
    sharingDisabled = true,
    keepOnDeath = true,
    actsAsSwordGroup = true,
    image = images.kits.summoner.kaida_claw_image,
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    cooldownId = CooldownId.SUMMONER_CLAW_ATTACK,
    maxStackSize = {
        amount = 1
    },
    replaces = { ItemType.SUMMONER_CLAW_3 }
}
t7[ItemType.PIT] = {
    displayName = "Construction Pit",
    description = "Throw this item to create a pit at its location. Try make enemies fall into the void!",
    image = images.weapons.pit_image,
    projectileSource = {
        fireDelaySec = 1,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 10787
            return "pit"
        end,
        ammoItemTypes = { ItemType.PIT },
        launchSound = { GameSound.TELEPEARL_THROW },
        firstPerson = {
            fireAnimation = AnimationType.FP_USE_ITEM
        },
        thirdPerson = {
            fireAnimation = AnimationType.PUNCH
        }
    }
}
t7[ItemType.GUARDS_SPEAR] = {
    displayName = "Spear",
    sharingDisabled = true,
    image = images.weapons.spears.guards_spear_image,
    sword = {
        damage = 30,
        attackSpeed = 0.5,
        attackRange = 17.5,
        respectAttackSpeedForEffects = true,
        swingAnimations = {},
        idleAnimation = AnimationType.SCYTHE_HOLD,
        chargedAttack = {
            minChargeTimeSec = 0.2,
            maxChargeTimeSec = 1,
            walkSpeedModifier = {
                multiplier = 1,
                delay = 0.2
            },
            chargedSwingAnimations = {},
            firstPersonChargedSwingAnimations = { AnimationType.FP_TWIRLBLADE_ATTACK_2 }
        }
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    tierUpgradeElements = {
        {
            tierDescription = { "Applies poison on hit" }
        },
        {
            tierDescription = { "Increased damage" }
        }
    }
}
t7[ItemType.INVISIBLE_CLOAK] = {
    displayName = "Cloak",
    description = "become invisible after staying still",
    sharingDisabled = true,
    image = images.items.cloak_image,
    maxStackSize = {
        amount = 1
    },
    backpack = {
        cooldown = 10
    },
    tierUpgradeElements = {
        {
            tierDescription = { "Gain critical strike for a short period after leaving invisibility" }
        },
        {
            tierDescription = { "Landing a critical strike grants a temporary speed boost" }
        },
        {
            tierDescription = { "Gain critical strike for longer after leaving invisibility" }
        }
    }
}
t7[ItemType.UNSTABLE_PORTAL] = {
    displayName = "Unstable Portal",
    description = "Teleport you to a random location",
    sharingDisabled = true,
    image = images.items.kill_feed_icon_2,
    consumable = {
        consumeTime = 0.5,
        blockingStatusEffects = { StatusEffectType.GROUNDED }
    },
    maxStackSize = {
        amount = 2
    }
}
t7[ItemType.POGO_STICK] = {
    displayName = "Pogo Stick",
    description = "",
    image = images.locker.lobby_gadgets.pogo_stick.lobby_pogo_stick_image
}
t7[ItemType.SPRING_PUNCH] = {
    displayName = "Punch Gun",
    description = "Yeet your enemies with a spring loaded punch!",
    maxStackSize = {
        amount = 1
    },
    thirdPerson = {
        holdAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
    },
    image = images.locker.lobby_gadgets.spring_punch.lobby_spring_punch_image,
    firstPerson = {
        scale = 0.8
    }
}
t7[ItemType.ROYALE_BED] = {
    displayName = "Bed",
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastProof = true,
        blastResistance = 1E+07,
        seeThrough = true,
        disableInventoryPickup = true,
        health = 18,
        healthType = BlockHealthType.GLOBAL,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "royale-bed" },
        minecraftConversions = {
            {
                blockId = 12005
            }
        }
    }
}
PINATA = ItemType.GRAVE_TRAP
t8 = {
    displayName = "Grave Trap",
    image = images.kits.defender.grave_trap_image
}
t9 = {
    seeThrough = true,
    health = 18,
    disableInventoryPickup = true,
    maxPlaced = 1,
    breakType = BreakBlockDamageType.STONE
}

function t9.createBreakAudioPlayers() -- line: 10915
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "GraveTrap" }
t9.minecraftConversions = {
    {
        blockId = 8022
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.IRON_PICKAXE_SWORD] = {
    displayName = "Iron PickAxe",
    description = "Handy tool for mining crystals",
    image = images.items.tools.cake_breakspeed_image,
    sword = {
        damage = 1,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackSpeed = 1,
        knockbackMultiplier = {
            disabled = true
        },
        swingSounds = { GameSound.JUGGERNAUT_ATTACK_SWING_1 },
        swingAnimations = {}
    }
}
t7[ItemType.DIAMOND_PICKAXE_SWORD] = {
    displayName = "Iron PickAxe",
    description = "Handy tool for mining crystals",
    image = images.items.tools.cake_breakspeed_image,
    sword = {
        damage = 1,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackSpeed = 1,
        knockbackMultiplier = {
            disabled = true
        },
        swingSounds = { GameSound.JUGGERNAUT_ATTACK_SWING_1 },
        swingAnimations = {}
    }
}
PINATA = ItemType.SPIDER_QUEEN_WEB
t8 = {
    displayName = "Spider Queen's Web",
    description = "",
    image = images.blocks.spider_web.icon
}
t9 = {
    cannotPathfindOn = true,
    seeThrough = true,
    noSuffocation = true,
    health = 1,
    disableInventoryPickup = true,
    disableInCreative = true,
    flammable = true,
    flameSpreadStopChance = 0.1,
    blastResistance = 0.3,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 10966
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.SPIDER_WEB_BLOCK_BROKEN)
end

t9.minecraftConversions = {
    {
        blockId = 8033
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.CRYSTAL_ORE] = {
    displayName = "Mysterious Crystal",
    hotbarFillRight = true,
    displayNameColor = Theme.mcPink,
    image = images.items.resources.crystal_ore_image
}
PINATA = ItemType.HALLOWEEN_CRYSTAL_BLOCK
t8 = {
    displayName = "Mysterious Crystal",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    health = 39,
    disableInventoryPickup = true,
    noRegen = true,
    seeThrough = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 10994
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

function t9.createHitAudioPlayers() -- line: 10997
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.MINER_STONE_HIT_1)
end

t8.block = t9
t7[PINATA] = t8
t7[ItemType.KNIGHT_SHIELD] = {
    displayName = "Guard's Shield",
    description = "Reduces incoming damage and knockback when held and can be used to bash enemies when in a defensive stance.",
    sharingDisabled = true,
    image = BedwarsImageId.KNIGHT_SHIELD_RENDER,
    maxStackSize = {
        amount = 1
    },
    durability = {
        itemHealth = 100
    },
    firstPerson = {
        verticalOffset = -0.9
    },
    sword = {
        damage = 30,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackSpeed = 0.8,
        knockbackMultiplier = {
            horizontal = 1.5
        },
        attackRange = 3.5 * BLOCK_SIZE,
        swingSounds = {
            GameSound.JUGGERNAUT_ATTACK_SWING_1,
            GameSound.JUGGERNAUT_ATTACK_SWING_2
        },
        swingAnimations = { AnimationType.KNIGHT_SHIELD_THIRD_PERSON_BASH }
    }
}
t7[ItemType.BLOCK_REPAIR_TOOL] = {
    displayName = "Repair Tool",
    description = "Use to repair blocks",
    sharingDisabled = true,
    image = images.items.tools.block_repair_tool_image,
    blockRepair = {}
}
t7[ItemType.CHRISTMAS_TREE_DEPLOY] = {
    displayName = "Christmas Tree",
    image = images.events.christmas.christmas_tree_deploy_image,
    consumable = {
        consumeTime = 1,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.LOVE_CHAIR_DEPLOY] = {
    displayName = "Love Chair",
    image = images.items.deployables.love_chair_deploy_image,
    consumable = {
        consumeTime = 1,
        soundOverride = "None",
        disableAnimation = true
    }
}
t7[ItemType.SUMMON_STONE] = {
    displayName = "Summon Stone",
    sharingDisabled = true,
    image = BedwarsImageId.SUMMON_STONE,
    maxStackSize = {
        amount = SpiritSummonerBalance.MAX_SPIRITS
    }
}
t7[ItemType.SPIRIT_STAFF] = {
    displayName = "Spirit Staff",
    sharingDisabled = true,
    image = BedwarsImageId.SPIRIT_STAFF,
    multiProjectileSource = {
        attack_spirit = SpiritSummonerProjectile[SummonedSpiritType.ATTACK],
        heal_spirit = SpiritSummonerProjectile[SummonedSpiritType.HEAL]
    }
}
t7[ItemType.SPIRIT_TIER_1] = {
    displayName = "Spirit Tier I",
    description = "Upgrades your current spirit tier, making your spirits stronger.",
    image = BedwarsImageId.SPIRIT_SUMMONER_TIER_1_LARGE
}
t7[ItemType.SPIRIT_TIER_2] = {
    displayName = "Spirit Tier II",
    description = "Upgrades your current spirit tier, making your spirits stronger.",
    image = BedwarsImageId.SPIRIT_SUMMONER_TIER_2_LARGE
}
t7[ItemType.SPIRIT_TIER_3] = {
    displayName = "Spirit Tier III",
    description = "Upgrades your current spirit tier, making your spirits stronger.",
    image = BedwarsImageId.SPIRIT_SUMMONER_TIER_3_LARGE
}
t7[ItemType.LOBBY_BOOMERANG] = {
    displayName = "Bananarang",
    sharingDisabled = true,
    description = "Go bananas with this bundle of boomerangs!",
    image = images.weapons.bananarang_image,
    projectileSource = {
        fireDelaySec = 0.3,
        maxStrengthChargeSec = 1,
        minStrengthScalar = 1,
        projectileType = function() -- projectileType | line: 11096
            return "bananarang"
        end,
        firstPerson = {
            aimAnimation = AnimationType.FP_LASSO_CHARGE,
            fireAnimation = AnimationType.FP_USE_ITEM
        }
    }
}
t7[ItemType.LOBBY_KAIDA_CLAW] = {
    displayName = "Kaida Claw",
    sharingDisabled = true,
    keepOnDeath = true,
    actsAsSwordGroup = true,
    image = images.kits.summoner.kaida_claw_image,
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    },
    cooldownId = CooldownId.SUMMONER_CLAW_ATTACK,
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.LOBBY_POGO_STICK] = {
    displayName = "Pogo Stick",
    description = "",
    image = images.locker.lobby_gadgets.pogo_stick.lobby_pogo_stick_image
}
t7[ItemType.LOBBY_VIP_HOVERBOARD] = {
    displayName = "Hover T-300",
    description = "Newest generation of hoverboard developed by Heppy Tech Inc.",
    image = BedwarsImageId.VIP_HOVER_BOARD
}
t7[ItemType.LOBBY_SHRINK_POTION] = {
    displayName = "Shrink Potion",
    description = "Consume potion to grow yourself a bigger head.",
    image = images.locker.lobby_gadgets.shrink_potion.lobby_shrink_potion_image,
    consumable = {
        consumeTime = 0.8,
        potion = true
    }
}
t7[ItemType.LOBBY_DRAGON_MORTAR] = {
    displayName = "Dragon Mortar",
    description = "Launch a festive dragon rocket to deal damage in an area!",
    image = images.items.mortar.dragon_mortar
}
PINATA = ItemType.TEARBLOOM_SEED
t8 = {
    displayName = "Tearbloom Seed",
    sharingDisabled = true,
    image = BedwarsImageId.TEARBLOOM_SEED
}
t8.description = "Heals nearby allies for " .. tostring(SpiritGardenerKitBalance.TEARBLOOM_BUFF_HEAL_PER_STACK) .. " health per second when fully grown"
t8.placesBlock = {
    blockType = ItemType.TEARBLOOM_FLOWER
}
t7[PINATA] = t8
PINATA = ItemType.TEARBLOOM_FLOWER
t8 = {
    displayName = "Tearbloom Flower"
}
t9 = {
    ignorePathfind = true,
    denyPlaceOn = true,
    seeThrough = true,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    noRegen = true,
    hideDamageTextures = true,
    noSuffocation = true,
    flammable = true,
    flameSpreadStopChance = 0.4,
    disableFlamableByTeammates = true,
    healthType = BlockHealthType.GLOBAL,
    breakType = BreakBlockDamageType.WOOD,
    health = SpiritGardenerKitBalance.FLOWER_HEALTH,
    placedBy = {
        itemType = ItemType.TEARBLOOM_SEED
    }
}

function t9.createPlaceAudioPlayers() -- line: 11168
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.CROP_PLANT_1, GameSound.CROP_PLANT_2, GameSound.CROP_PLANT_3)
end

t9.collectionServiceTags = { "SpiritGardenerFlower" }
t8.block = t9
t8.image = BedwarsImageId.TEARBLOOM_FLOWER
t7[PINATA] = t8
PINATA = ItemType.SOULVINE_SEED
t8 = {
    displayName = "Soulvine Seed",
    sharingDisabled = true
}
t8.description = "Grants nearby allies a " .. tostring(SpiritGardenerKitBalance.SOULVINE_BUFF_DAMAGE_PERCENT_PER_STACK) .. "% damage buff when fully grown"
t8.image = BedwarsImageId.SOULVINE_SEED
t8.placesBlock = {
    blockType = ItemType.SOULVINE_FLOWER
}
t7[PINATA] = t8
PINATA = ItemType.SOULVINE_FLOWER
t8 = {
    displayName = "Soulvine Flower"
}
t9 = {
    ignorePathfind = true,
    denyPlaceOn = true,
    seeThrough = true,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    noRegen = true,
    hideDamageTextures = true,
    noSuffocation = true,
    flammable = true,
    flameSpreadStopChance = 0.4,
    disableFlamableByTeammates = true,
    healthType = BlockHealthType.GLOBAL,
    breakType = BreakBlockDamageType.DIRT,
    health = SpiritGardenerKitBalance.FLOWER_HEALTH,
    placedBy = {
        itemType = ItemType.SOULVINE_SEED
    }
}

function t9.createPlaceAudioPlayers() -- line: 11204
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.CROP_PLANT_1, GameSound.CROP_PLANT_2, GameSound.CROP_PLANT_3)
end

t9.collectionServiceTags = { "SpiritGardenerFlower" }
t8.block = t9
t8.image = BedwarsImageId.SOULVINE_FLOWER
t7[PINATA] = t8
PINATA = ItemType.CRYSTALHEART_SEED
t8 = {
    displayName = "Crystalheart Seed",
    sharingDisabled = true
}
t8.description = "Plant near a team generator for a " .. tostring((math.round((SpiritGardenerKitBalance.FLOWER_TEAM_GENERATOR_SPEED_MULTIPLIER - 1) * 100))) .. "% speed increase or a global generator for a " .. tostring((math.round((SpiritGardenerKitBalance.FLOWER_GLOBAL_GENERATOR_SPEED_MULTIPLIER - 1) * 100))) .. "% speed increase when fully grown"
t8.image = BedwarsImageId.CRYSTALHEART_SEED
t8.placesBlock = {
    blockType = ItemType.CRYSTALHEART_FLOWER
}
t7[PINATA] = t8
PINATA = ItemType.CRYSTALHEART_FLOWER
t8 = {
    displayName = "Crystalheart Flower"
}
t9 = {
    ignorePathfind = true,
    denyPlaceOn = true,
    seeThrough = true,
    disableInventoryPickup = true,
    unbreakableByTeammates = true,
    noRegen = true,
    hideDamageTextures = true,
    noSuffocation = true,
    flammable = true,
    flameSpreadStopChance = 0.4,
    disableFlamableByTeammates = true,
    healthType = BlockHealthType.GLOBAL,
    breakType = BreakBlockDamageType.DIRT,
    health = SpiritGardenerKitBalance.FLOWER_HEALTH,
    placedBy = {
        itemType = ItemType.CRYSTALHEART_SEED
    }
}

function t9.createPlaceAudioPlayers() -- line: 11240
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.CROP_PLANT_1, GameSound.CROP_PLANT_2, GameSound.CROP_PLANT_3)
end

t9.collectionServiceTags = { "SpiritGardenerFlower" }
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.VOID_BAIT
t8 = {
    displayName = "Void Rock",
    footstepSound = BlockFootstepSound.VOID
}
t9 = {
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 11259
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "void_bait" }
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.SCARAB_PORTAL
t8 = {
    displayName = "Scarab Portal",
    footstepSound = BlockFootstepSound.VOID
}
t9 = {
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 11270
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "scarab_portal" }
t8.block = t9
t7[PINATA] = t8
t7[ItemType.CHRISTMAS_SCAFFOLD] = {
    displayName = "Scaffold",
    sharingDisabled = true,
    footstepSound = BlockFootstepSound.WOOD,
    block = {
        blastResistance = 1.4,
        health = 1,
        disableInventoryPickup = true,
        flammable = true,
        breakType = BreakBlockDamageType.WOOD,
        greedyMesh = {
            textures = {},
            rotation = {}
        },
        collectionServiceTags = { "scaffold" }
    }
}
t7[ItemType.CHRISTMAS_DRAWBRIDGE] = {
    displayName = "Bridge Printer",
    description = "Hit with your hammer to toggle a scaffold bridge!",
    sharingDisabled = true,
    footstepSound = BlockFootstepSound.STONE,
    block = {
        blastResistance = 1.4,
        health = 10,
        disableInventoryPickup = true,
        maxPlaced = 24,
        breakType = BreakBlockDamageType.STONE,
        greedyMesh = {
            textures = {},
            rotation = {}
        }
    },
    drawBridgeSource = {}
}
t7[ItemType.SNAKE_SHRINE] = {
    displayName = "Snake Shrine",
    block = {
        isImportantBlock = true,
        blastProof = true,
        health = 20,
        breakType = BreakBlockDamageType.WOOD,
        collectionServiceTags = { "SnakeShrine" }
    }
}
PINATA = ItemType.LADDER
t8 = {
    displayName = "Ladder",
    image = images.items.ladder_image
}
t9 = {
    health = 10,
    hideDamageTextures = true,
    noSuffocation = true,
    breakType = BreakBlockDamageType.WOOD
}

function t9.createPlaceAudioPlayers() -- line: 11326
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.denyPlaceOnBlockTypes = {
    ItemType.LADDER,
    ItemType.VINE_LADDER
}
t9.placementFaces = {
    Enum.NormalId.Front,
    Enum.NormalId.Back,
    Enum.NormalId.Left,
    Enum.NormalId.Right
}
t9.attachmentFace = Enum.NormalId.Back
t9.minecraftConversions = {
    {
        blockId = 65
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.VINE_LADDER
t8 = {
    displayName = "Vine Ladder",
    image = BedwarsImageId.VINE_TEXTURE
}
t9 = {
    health = 5,
    hideDamageTextures = true,
    noSuffocation = true,
    breakType = BreakBlockDamageType.WOOD
}

function t9.createPlaceAudioPlayers() -- line: 11345
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.minecraftConversions = {
    {
        blockId = 100006
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.FLASK] = {
    displayName = "Flask",
    removeFromCustoms = true
}
t7[ItemType.FLYING_CARPET_DEPLOY] = {
    displayName = "Flying Carpet",
    description = "Your very own flying carpet!",
    sharingDisabled = true,
    image = images.items.deployables.flying_carpet_deploy_image,
    consumable = {
        consumeTime = 0,
        soundOverride = "None",
        disableAnimation = true
    }
}
PINATA = ItemType.SACROPHAGUS
t8 = {
    displayName = "Sacrophagus",
    image = images.items.sacrophagus_image
}
t9 = {
    seeThrough = true,
    health = 100,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 11376
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "sacrophagus" }
t9.minecraftConversions = {
    {
        blockId = 8010
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.SUMMER_2025_TREASURE_MAP] = {
    displayName = "Enchanted Map",
    description = "Follow this map to find a treasure!",
    keepOnDeath = true,
    image = BedwarsImageId.SUMMER_2025_TREASURE_MAP,
    maxStackSize = {
        amount = 1
    }
}
t7[ItemType.WATERMELON] = {
    displayName = "Watermelon",
    description = "A refreshing summer treat! Just make sure you spit out those seeds!",
    image = images.items.watermelon_image,
    consumable = {
        consumeTime = 1
    }
}
t7[ItemType.DUCT_TAPE] = {
    displayName = "Duct Tape",
    description = "Patches inflatable bed punctures.",
    sharingDisabled = true,
    image = images.items.duct_tape_image,
    maxStackSize = {
        amount = 3
    }
}
PINATA = ItemType.COTTON_CANDY_BLOCK
t8 = {
    displayName = "Cotton Candy Block",
    description = "A fluffy block that is weak to water.",
    footstepSound = BlockFootstepSound.WOOL
}
t9 = {
    blastResistance = 0.65,
    wool = true,
    flammable = true,
    disableInventoryPickup = true,
    regenSpeed = 0.05,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 11419
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.WOOL_BREAK)
end

function t9.createPlaceAudioPlayers() -- line: 11422
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {}
}
t9.health = CottonCandyBlockConfig.HEALTH
t9.minecraftConversions = {
    {
        blockId = 18,
        mapBlockOverride = {
            filterType = "Include",
            mapNames = { "summerWars_Rock-Pools" },
            config = {
                breakable = true
            }
        }
    }
}
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.COTTON_CANDY_BLOCK_BLUE
t8 = {
    displayName = "Blue Cotton Candy Block",
    description = "A fluffy block that is weak to water.",
    footstepSound = BlockFootstepSound.WOOL
}
t9 = {
    blastResistance = 0.65,
    wool = true,
    flammable = true,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 11452
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.WOOL_BREAK)
end

function t9.createPlaceAudioPlayers() -- line: 11455
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {}
}
t9.health = CottonCandyBlockConfig.HEALTH
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.COTTON_CANDY_BLOCK_PINK
t8 = {
    displayName = "Pink Cotton Candy Block",
    description = "A fluffy block that is weak to water.",
    footstepSound = BlockFootstepSound.WOOL
}
t9 = {
    blastResistance = 0.65,
    wool = true,
    flammable = true,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 11474
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.WOOL_BREAK)
end

function t9.createPlaceAudioPlayers() -- line: 11477
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {}
}
t9.health = CottonCandyBlockConfig.HEALTH
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.COTTON_CANDY_BLOCK_ORANGE
t8 = {
    displayName = "Orange Cotton Candy Block",
    description = "A fluffy block that is weak to water.",
    footstepSound = BlockFootstepSound.WOOL
}
t9 = {
    blastResistance = 0.65,
    wool = true,
    flammable = true,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 11496
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.WOOL_BREAK)
end

function t9.createPlaceAudioPlayers() -- line: 11499
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {}
}
t9.health = CottonCandyBlockConfig.HEALTH
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.COTTON_CANDY_BLOCK_YELLOW
t8 = {
    displayName = "Yellow Cotton Candy Block",
    description = "A fluffy block that is weak to water.",
    footstepSound = BlockFootstepSound.WOOL
}
t9 = {
    blastResistance = 0.65,
    wool = true,
    flammable = true,
    disableInventoryPickup = true,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 11518
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.WOOL_BREAK)
end

function t9.createPlaceAudioPlayers() -- line: 11521
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
end

t9.greedyMesh = {
    textures = {}
}
t9.health = CottonCandyBlockConfig.HEALTH
t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.COTTON_CANDY_MACHINE
t8 = {
    displayName = "Cotton Candy Machine",
    description = "A cotton candy machine prefab block for the Water Gun LTM.",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    seeThrough = true,
    noSuffocation = true,
    unbreakable = true,
    denyPlaceOn = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 11540
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GENERIC_BLOCK_HIT)
end

function t9.createPlaceAudioPlayers() -- line: 11543
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.health = CottonCandyMachineConfig.HEALTH
t9.minecraftConversions = {
    {
        blockId = 12023
    }
}
t9.collectionServiceTags = { "CottonCandyMachine" }
t8.block = t9
t7[PINATA] = t8
t7[ItemType.WATER_GUN] = {
    displayName = "Water Gun",
    description = "Soak enemies and put out fires!",
    sharingDisabled = true,
    image = images.weapons.aqua.aqua_gun_image,
    projectileSource = {
        fireDelaySec = 0.3,
        projectileType = function() -- projectileType | line: 11562
            return "water"
        end,
        launchSound = {
            GameSound.WATER_SHOT_1,
            GameSound.WATER_SHOT_2,
            GameSound.WATER_SHOT_3,
            GameSound.WATER_SHOT_4
        },
        thirdPerson = {
            aimAnimation = AnimationType.HEADHUNTER_AIM,
            fireAnimation = AnimationType.HEADHUNTER_SHOOT
        }
    },
    firstPerson = {
        verticalOffset = -1,
        horizontalOffset = 1
    }
}
t7[ItemType.AQUA_GUN] = {
    displayName = "Water Gun",
    description = "Soak enemies and put out fires!",
    sharingDisabled = true,
    image = images.weapons.aqua.aqua_gun_image,
    projectileSource = {
        fireDelaySec = 0.3,
        projectileType = function() -- projectileType | line: 11583
            return "single_water_bullet"
        end,
        launchSound = {
            GameSound.WATER_SHOT_1,
            GameSound.WATER_SHOT_2,
            GameSound.WATER_SHOT_3,
            GameSound.WATER_SHOT_4
        },
        thirdPerson = {
            aimAnimation = AnimationType.HEADHUNTER_AIM,
            fireAnimation = AnimationType.HEADHUNTER_SHOOT
        }
    },
    firstPerson = {
        verticalOffset = -1,
        horizontalOffset = 1
    }
}
t7[ItemType.HIVE_UPGRADE_1] = {
    displayName = "Hive Upgrade 1",
    description = "Increase Duration of hive",
    image = BedwarsImageId.SCARAB_SPAWNER_1
}
t7[ItemType.HIVE_UPGRADE_2] = {
    displayName = "Hive Upgrade 2",
    description = "Spawn a exploding scarab once a while",
    image = BedwarsImageId.SCARAB_SPAWNER_2
}
t7[ItemType.HIVE_UPGRADE_3] = {
    displayName = "Hive Upgrade 3",
    description = "Have a chance to spawn an extra scarab",
    image = BedwarsImageId.SCARAB_SPAWNER_3
}
t7[ItemType.SCARAB_UPGRADE_1] = {
    displayName = "Scarab Upgrade 1",
    description = "Increase Scarab's health and damage and let them fly",
    image = BedwarsImageId.SCARAB_1
}
t7[ItemType.SCARAB_UPGRADE_2] = {
    displayName = "Scarab Upgrade 2",
    description = "Increase Scarab's health,damage and movement speed",
    image = BedwarsImageId.SCARAB_2
}
t7[ItemType.SCARAB_UPGRADE_3] = {
    displayName = "Scarab Upgrade 3",
    description = "Increase Scarab's health and damage. Heal owner for 1 hp whenever they damage a player",
    image = BedwarsImageId.SCARAB_2
}
PINATA = ItemType.SCARAB_SPAWNER
t8 = {
    displayName = "Hive",
    sharingDisabled = true,
    keepOnDeath = true,
    footstepSound = BlockFootstepSound.VOID
}
t9 = {
    disableInventoryPickup = true,
    health = 25,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 11634
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.collectionServiceTags = { "scarab_spawner" }
t8.block = t9
t8.image = BedwarsImageId.SCARAB_SPAWNER_1
t7[PINATA] = t8
t7[ItemType.WOOD_GUN_BLADE] = {
    displayName = "Wood Cutlass and Blunderbuss",
    image = images.kits.gun_blade.wood_gun_blade_image,
    sword = {
        damage = 20,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.STONE_GUN_BLADE] = {
    displayName = "Stone Cutlass and Blunderbuss",
    image = images.kits.gun_blade.stone_gun_blade_image,
    sword = {
        damage = 25,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.IRON_GUN_BLADE] = {
    displayName = "Iron Cutlass and Blunderbuss",
    image = images.kits.gun_blade.iron_gun_blade_image,
    sword = {
        damage = 30,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.DIAMOND_GUN_BLADE] = {
    displayName = "Diamond Cutlass and Blunderbuss",
    image = images.kits.gun_blade.diamond_gun_blade_image,
    sword = {
        damage = 42,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.EMERALD_GUN_BLADE] = {
    displayName = "Emerald Cutlass and Blunderbuss",
    image = images.kits.gun_blade.emerald_gun_blade_image,
    sword = {
        damage = 55,
        attackSpeed = BaseWeaponBalance.SWORD_SWING_COOLDOWN
    },
    firstPerson = {
        scale = 0.8,
        verticalOffset = -1.2
    }
}
t7[ItemType.PILLOW] = {
    displayName = "Pillow",
    description = "Usage: Place under your head when sleeping to achieve maximum comfort.",
    image = images.weapons.pillow_image,
    sword = {
        damage = 1,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        multiHitCheckDurationSec = 0.25,
        attackSpeed = BaseWeaponBalance.HAMMER_SWING_COOLDOWN,
        attackRange = 5 * BLOCK_SIZE,
        swingSounds = {
            GameSound.GAUNTLETS_JAB_SWING_1,
            GameSound.GAUNTLETS_JAB_SWING_2
        },
        swingAnimations = {
            AnimationType.GREAT_HAMMER_SWING_1,
            AnimationType.GREAT_HAMMER_SWING_2
        },
        firstPersonSwingAnimations = {
            AnimationType.GREAT_HAMMER_SWING_1_FP,
            AnimationType.GREAT_HAMMER_SWING_2_FP
        },
        knockbackMultiplier = {
            horizontal = 1.2,
            vertical = 1.1
        },
        chargedAttack = {
            showHoldProgressAfterSec = 0.25,
            attackCooldown = 0.65,
            bonusDamage = 1,
            maxChargeTimeSec = BaseWeaponBalance.HAMMER_CHARGE_TIME,
            minChargeTimeSec = BaseWeaponBalance.HAMMER_CHARGE_TIME,
            bonusKnockback = {
                horizontal = 0.2,
                vertical = 0.1
            },
            walkSpeedModifier = {
                multiplier = 0.9
            },
            chargingEffects = {
                thirdPersonAnim = AnimationType.GREAT_HAMMER_CHARGE,
                firstPersonAnim = AnimationType.GREAT_HAMMER_CHARGE_FP
            },
            chargedSwingAnimations = { AnimationType.JUGGERNAUT_ATTACK_3 },
            firstPersonChargedSwingAnimations = { AnimationType.JUGGERNAUT_ATTACK_3_FP },
            chargedSwingSounds = { GameSound.GAUNTLETS_JAB_SWING_2 }
        }
    },
    firstPerson = {
        scale = 0.8
    }
}
PINATA = ItemType.EXPLODING_TANK_BLOCK
t8 = {
    displayName = "Explosive Tank",
    description = "Placeable explosive. Hitting it triggers a 1-second countdown before detonation",
    image = BedwarsImageId.EXPLODING_TANK_BLOCK_RENDER,
    maxStackSize = {
        amount = 8
    }
}
t9 = {
    health = 50,
    blastProof = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createHitAudioPlayers() -- line: 11758
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t8.block = t9
t7[PINATA] = t8
t7[ItemType.FIREWORK_BACKPACK] = {
    displayName = "Firework Backpack",
    description = "Launch yourself into the sky with a firework burst! Spawns 2 balloons to float safely back down.",
    sharingDisabled = true,
    image = images.items.backpacks.firework_backpack_image,
    maxStackSize = {
        amount = 1
    },
    backpack = {
        activeAbility = true
    }
}
t7[ItemType.AERY_CROWN] = {
    displayName = "Aery Crown",
    sharingDisabled = true,
    removeFromCustoms = true,
    armor = {
        damageReductionMultiplier = 1,
        slot = ArmorSlot.HELMET
    },
    image = images.kits.aery.aery_crown_image
}
t7[ItemType.ADETUNDE_CROWN] = {
    displayName = "Adetunde Crown",
    sharingDisabled = true,
    removeFromCustoms = true,
    armor = {
        damageReductionMultiplier = 1,
        slot = ArmorSlot.HELMET
    },
    image = images.locker.lobby_gadgets.adetunde_crown.adetunde_crown_image
}
t7[ItemType.ELEKTRA_CROWN] = {
    displayName = "Elektra Crown",
    sharingDisabled = true,
    removeFromCustoms = true,
    armor = {
        damageReductionMultiplier = 1,
        slot = ArmorSlot.HELMET
    },
    image = images.kits.elektra.elektra_crown_image
}
t7[ItemType.BRB_SIGN] = {
    displayName = "Brb sign",
    image = images.items.brb_sign_image
}
PINATA = ItemType.GRAVE_TRAP_BLOCK
t8 = {
    displayName = "Grave Trap Block",
    footstepSound = BlockFootstepSound.GUM
}
t9 = {
    disableInventoryPickup = true,
    disableEnemyInventoryPickup = true,
    unbreakable = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createBreakAudioPlayers() -- line: 11816
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.GUMBALL_LAUNCHER_SPLATTER_1)
end

t9.collectionServiceTags = { "GraveTrapFloor" }
t9.minecraftConversions = {
    {
        blockId = 8026
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.METEOR_CALLER] = {
    displayName = "Meteor Caller",
    description = "Summon a Meteor",
    image = BedwarsImageId.METEOR_STAFF
}
t7[ItemType.FROST_STAFF_3] = {
    displayName = "Frost Staff 3",
    description = "Switch between frost mist and icicle shots. Both deal damage and apply Cold. Build enough stacks to Freeze enemies.",
    sharingDisabled = true,
    image = images.kits.winter_lady.frost_staff_3_image,
    projectileSource = {
        maxStrengthChargeSec = 0.75,
        fireDelaySec = 0.8,
        walkSpeedMultiplier = 0.35,
        projectileType = function() -- projectileType | line: 11839
            return "frosty_snowball_3"
        end,
        chargeBeginSound = { GameSound.FROST_STAFF_CHARGE },
        launchSound = { GameSound.FROST_STAFF_SHOOT },
        firstPerson = {
            aimAnimation = AnimationType.FP_CROSSBOW_AIM,
            fireAnimation = AnimationType.FP_CROSSBOW_FIRE
        },
        thirdPerson = {
            fireAnimation = AnimationType.SPEAR_STAB_1,
            aimAnimation = AnimationType.ICE_MAGE_CHARGE
        },
        cooldownId = CooldownId.FROSTY_GUN_PROJECTILE,
        cooldownBar = {
            colorGradient = ColorSequence.new(Color3.fromRGB(4, 255, 255))
        }
    }
}
t7[ItemType.FROST_STAFF_2] = {
    displayName = "Frost Staff 2",
    description = "Switch between frost mist and icicle shots. Both deal damage and apply Cold. Build enough stacks to Freeze enemies.",
    sharingDisabled = true,
    image = images.kits.winter_lady.frost_staff_2_image,
    projectileSource = {
        maxStrengthChargeSec = 0.8,
        fireDelaySec = 0.9,
        walkSpeedMultiplier = 0.35,
        projectileType = function() -- projectileType | line: 11867
            return "frosty_snowball_2"
        end,
        chargeBeginSound = { GameSound.FROST_STAFF_CHARGE },
        launchSound = { GameSound.FROST_STAFF_SHOOT },
        firstPerson = {
            aimAnimation = AnimationType.FP_CROSSBOW_AIM,
            fireAnimation = AnimationType.FP_CROSSBOW_FIRE
        },
        thirdPerson = {
            fireAnimation = AnimationType.SPEAR_STAB_1,
            aimAnimation = AnimationType.ICE_MAGE_CHARGE
        },
        cooldownId = CooldownId.FROSTY_GUN_PROJECTILE,
        cooldownBar = {
            colorGradient = ColorSequence.new(Color3.fromRGB(4, 255, 255))
        }
    }
}
t7[ItemType.FROST_STAFF_1] = {
    displayName = "Frost Staff 1",
    description = "Spray frost mist to deal damage and apply Cold. Build enough stacks to Freeze enemies.",
    sharingDisabled = true,
    image = images.kits.winter_lady.frost_staff_1_image,
    projectileSource = {
        maxStrengthChargeSec = 0.85,
        fireDelaySec = 1,
        walkSpeedMultiplier = 0.35,
        projectileType = function() -- projectileType | line: 11895
            return "frosty_snowball_1"
        end,
        chargeBeginSound = { GameSound.FROST_STAFF_CHARGE },
        launchSound = { GameSound.FROST_STAFF_SHOOT },
        firstPerson = {
            aimAnimation = AnimationType.FP_CROSSBOW_AIM,
            fireAnimation = AnimationType.FP_CROSSBOW_FIRE
        },
        thirdPerson = {
            fireAnimation = AnimationType.SPEAR_STAB_1,
            aimAnimation = AnimationType.ICE_MAGE_CHARGE
        },
        cooldownId = CooldownId.FROSTY_GUN_PROJECTILE,
        cooldownBar = {
            colorGradient = ColorSequence.new(Color3.fromRGB(4, 255, 255))
        }
    }
}
PINATA = ItemType.IRON_ORE
t8 = {
    displayName = "Iron Ore",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    blastResistance = 0.5,
    health = 100,
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 11927
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.ORE_HIT_1, GameSound.ORE_HIT_2, GameSound.ORE_HIT_3)
end

t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.DIAMOND_ORE
t8 = {
    displayName = "Diamond Ore",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    blastResistance = 0.5,
    health = 100,
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 11942
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.ORE_HIT_1, GameSound.ORE_HIT_2, GameSound.ORE_HIT_3)
end

t8.block = t9
t7[PINATA] = t8
PINATA = ItemType.EMERALD_ORE
t8 = {
    displayName = "Emerald Ore",
    footstepSound = BlockFootstepSound.STONE
}
t9 = {
    blastResistance = 0.5,
    health = 100,
    breakType = BreakBlockDamageType.STONE,
    greedyMesh = {
        textures = {}
    }
}

function t9.createHitAudioPlayers() -- line: 11957
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.ORE_HIT_1, GameSound.ORE_HIT_2, GameSound.ORE_HIT_3)
end

t8.block = t9
t7[PINATA] = t8
t7[ItemType.LOBBY_SNOWBOARD] = {
    displayName = "Snowboard",
    description = "Spawn one of three different snowboards. No snow or slopes required!",
    image = BedwarsImageId.SNOWBOARD
}
t7[ItemType.LOBBY_SNOWBOARD_SPECIAL] = {
    displayName = "Gift-Wrapped Snowboard",
    description = "Spawn a special, gift-wrapped snowboard. No snow or slopes required!",
    image = BedwarsImageId.SNOWBOARD_SPECIAL
}
PINATA = ItemType.SNOW_PILE
t8 = {
    displayName = "Snow Pile",
    footstepSound = BlockFootstepSound.SNOW
}
t9 = {
    disableInventoryPickup = true,
    disableEnemyInventoryPickup = true,
    health = 1,
    seeThrough = true,
    canReplace = true,
    ignoreProjectileCollision = true,
    ignoreSwordRaycast = true,
    ignoreAbilityRaycast = true,
    ignorePathfind = true,
    requiresSupportingBlock = true,
    denyPlacingOnPrefabBlocks = true,
    breakType = BreakBlockDamageType.WOOL
}

function t9.createHitAudioPlayers() -- line: 11977
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.SNOW_FOOTSTEP_1, GameSound.SNOW_FOOTSTEP_2, GameSound.SNOW_FOOTSTEP_3, GameSound.SNOW_FOOTSTEP_4)
end

function t9.createPlaceAudioPlayers() -- line: 11980
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.SNOW_FOOTSTEP_1, GameSound.SNOW_FOOTSTEP_2, GameSound.SNOW_FOOTSTEP_3, GameSound.SNOW_FOOTSTEP_4)
end

t9.collectionServiceTags = { "SnowBlock" }
t9.minecraftConversions = {
    {
        blockId = 12025
    }
}
t8.block = t9
t7[PINATA] = t8
t7[ItemType.BABY_PENGUIN] = {
    displayName = "Baby Penguin",
    description = "Cute Baby Penguin, return them to Taliyah for reward",
    image = images.items.baby_penguin_image
}
t7[ItemType.SURVIVAL_IRON_ANVIL] = {
    displayName = "Power Cube",
    description = "Choose 1 of 3 upgrades. Common 70% • Rare 25% • Epic 5%",
    removeFromCustoms = true,
    image = images.blocks.lucky_block.icon
}
t7[ItemType.SURVIVAL_EMERALD_ANVIL] = {
    displayName = "Legendary Power Cube",
    description = "Choose 1 of 3 upgrades. Common 10% • Rare 55% • Epic 33% • Legendary 2%",
    removeFromCustoms = true,
    image = images.blocks.purple_lucky_block.icon
}
PINATA = ItemType.WEB_LAUNCHER
t8 = {
    displayName = "Web Launcher",
    description = "Maybe this can catch the naughty penguins",
    removeFromCustoms = true,
    image = images.weapons.big_web_launcher_image,
    cooldownId = CooldownId.WEB_LAUNCHER
}
t9 = {
    activeReload = true
}

if PlaceUtil.isGameServer() then
    t9.cooldownId = CooldownId.WEB_LAUNCHER
else
    t9.cooldownId = nil
end

function t9.projectileType() -- line: 12024
    return "penguin_web"
end

t9.launchSound = { GameSound.WEB_LAUNCH }
t9.thirdPerson = {
    fireAnimation = AnimationType.ROCKET_LAUNCHER_SHOT,
    aimAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
}
t9.fireDelaySec = PlaceUtil.isGameServer() and 10 or 1
t8.projectileSource = t9
t7[PINATA] = t8
t7[ItemType.BIG_WEB_LAUNCHER] = {
    displayName = "Web Launcher",
    removeFromCustoms = true,
    image = images.weapons.big_web_launcher_image,
    cooldownId = CooldownId.BIG_WEB_LAUNCHER,
    projectileSource = {
        fireDelaySec = 2.2,
        activeReload = true,
        projectileType = function() -- projectileType | line: 12042
            return "big_web"
        end,
        launchSound = { GameSound.WEB_LAUNCH },
        thirdPerson = {
            fireAnimation = AnimationType.ROCKET_LAUNCHER_SHOT,
            aimAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
        },
        beamModifier = {
            color = ColorSequence.new(Color3.fromRGB(255, 0, 0))
        }
    }
}
t7[ItemType.GIANT_NEEDLE] = {
    displayName = "Giant Needle",
    image = images.weapons.giant_needle_image,
    cooldownId = CooldownId.GIANT_NEEDLE_POKE,
    maxStackSize = {
        amount = 1
    },
    sword = {
        damage = 0,
        respectAttackSpeedForEffects = true,
        applyCooldownOnMiss = true,
        attackSpeed = 1,
        knockbackMultiplier = {
            disabled = true
        },
        chargedAttack = {
            skipSwingDamage = true,
            fireAtFullCharge = true,
            maxChargeTimeSec = GiantNeedleBalance.CHARGE_TIME_SECONDS,
            attackCooldown = GiantNeedleBalance.CHARGE_COOLDOWN_SECONDS,
            walkSpeedModifier = {
                multiplier = GiantNeedleBalance.CHARGING_WALK_SPEED_MULTIPLIER
            },
            chargedSwingAnimations = { AnimationType.RAPIER_THRUST_1 },
            firstPersonChargedSwingAnimations = { AnimationType.FP_DAGGER_SLASH },
            chargedSwingSounds = { GameSound.HERO_RAPIER_THRUST_1 },
            chargingEffects = {
                thirdPersonAnim = AnimationType.SPEAR_CHARGE_1
            }
        }
    }
}
t7[ItemType.AQUA_47] = {
    displayName = "Aqua-47",
    description = "Rapid fire water gun!",
    sharingDisabled = true,
    image = images.weapons.aqua.aqua_47_image,
    projectileSource = {
        fireDelaySec = 0.3,
        quickCastBullet = true,
        projectileType = function() -- projectileType | line: 12095
            return "water_bullet"
        end,
        launchSound = {
            GameSound.WATER_SHOT_1,
            GameSound.WATER_SHOT_2,
            GameSound.WATER_SHOT_3,
            GameSound.WATER_SHOT_4
        },
        thirdPerson = {
            aimAnimation = AnimationType.HEADHUNTER_AIM,
            fireAnimation = AnimationType.HEADHUNTER_SHOOT
        }
    },
    firstPerson = {
        verticalOffset = 0,
        horizontalOffset = 1
    }
}
t7[ItemType.HAIR_DRYER] = {
    displayName = "Hair Dryer",
    description = "Use it to quickly Dry your teammate!",
    sharingDisabled = true,
    image = images.weapons.hair_dryer_image,
    cooldownId = CooldownId.HAIR_DRYER
}
t7[ItemType.FISH_COIN] = {
    displayName = "Fish Coin",
    description = "Use to purchase fishing Rod",
    hotbarFillRight = true,
    sharingDisabled = true,
    displayNameColor = ColorUtil.hexColor(5636095),
    image = images.kits.fisherman.fish_coin,
    pickUpOverlaySound = GameSound.COIN_COLLECT
}
t7[ItemType.FISH_BAIT] = {
    displayName = "Fish Bait",
    description = "Has a chance to attract bigger fish",
    hotbarFillRight = true,
    sharingDisabled = true,
    displayNameColor = ColorUtil.hexColor(5636095),
    image = images.kits.fisherman.fish_bait,
    pickUpOverlaySound = GameSound.NEW_DIAMOND_PICKUP
}
PINATA = ItemType.SANTA_CHIMNEY
t8 = {
    displayName = "Santa's Chimney"
}
t9 = {
    health = 100,
    denyPlaceOn = true,
    disableInventoryPickup = true,
    cannotPathfindOn = true,
    hideDamageTextures = true,
    noRegen = true,
    noSuffocation = true,
    breakType = BreakBlockDamageType.STONE
}

function t9.createPlaceAudioPlayers() -- line: 12141
    -- upvalues: GameSound (copy), createAudioPlayers (copy)
    return createAudioPlayers(GameSound.STONE_BREAK)
end

t9.healthType = BlockHealthType.GLOBAL
t8.block = t9
t7[PINATA] = t8
t7[ItemType.GREEN_PRESENT] = {
    displayName = "Green Present",
    description = "Use to claim or upgrade Santa's chimney",
    disableDroppedItemMerge = true,
    sharingDisabled = true,
    image = images.items.green_present_render,
    maxStackSize = {
        amount = 1
    },
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 12164
            return "explosive_present"
        end,
        ammoItemTypes = { ItemType.GREEN_PRESENT },
        launchSound = { GameSound.SWORD_SWING_1 }
    }
}
t7[ItemType.RED_PRESENT] = {
    displayName = "Red Present",
    description = "Use to claim or upgrade Santa's chimney",
    disableDroppedItemMerge = true,
    sharingDisabled = true,
    image = images.items.red_present_render,
    maxStackSize = {
        amount = 1
    },
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 12184
            return "explosive_present"
        end,
        ammoItemTypes = { ItemType.RED_PRESENT },
        launchSound = { GameSound.SWORD_SWING_1 }
    }
}
t7[ItemType.SILVER_PRESENT] = {
    displayName = "Silver Present",
    description = "Use to claim or upgrade Santa's chimney",
    disableDroppedItemMerge = true,
    sharingDisabled = true,
    image = images.items.silver_present_render,
    maxStackSize = {
        amount = 1
    },
    projectileSource = {
        fireDelaySec = 0.4,
        maxStrengthChargeSec = 0.25,
        minStrengthScalar = 0.7692307692307692,
        projectileType = function() -- projectileType | line: 12204
            return "explosive_present"
        end,
        ammoItemTypes = { ItemType.SILVER_PRESENT },
        launchSound = { GameSound.SWORD_SWING_1 }
    }
}
SetupItemMetaBlockTextures(t7)
SetupItemMetaHitSounds(t7)

return {
    ARMOR_SCALE = 0.04,
    getItemMeta = function(p30) -- getItemMeta | line: 12217
        -- upvalues: t7 (copy)
        return t7[p30]
    end,
    items = t7
}
