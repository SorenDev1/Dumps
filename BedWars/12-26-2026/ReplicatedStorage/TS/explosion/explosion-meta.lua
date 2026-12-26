-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "sorcerer-balance")
local SorcererBalance, SorcererTier = v1.SorcererBalance, v1.SorcererTier
local FrostyBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-balance").FrostyBalance
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local TrapperBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-constants").TrapperBalance
local ExplodingTankBlockUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "exploding-tank-block", "exploding-tank-block-util").ExplodingTankBlockUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local t1 = {
    [ExplosionType.TNT] = {
        displayName = "TNT",
        damageMultiplier = 1,
        explodePower = 2.5,
        explodeRadius = 5,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 8 * BLOCK_SIZE
    },
    [ExplosionType.SIEGE_TNT] = {
        displayName = "SIEGE TNT",
        damageMultiplier = 1.15,
        explodePower = 6.2,
        explodeRadius = 7,
        ignoreBlastProof = true,
        knockbackMultiplier = {
            horizontal = 2.65,
            vertical = 2.5
        },
        damageRadius = 9 * BLOCK_SIZE,
        explosionSound = GameSound.SIEGE_TNT_EXPLODE_1,
        explosionParticleColor = Color3.fromRGB(33, 33, 33)
    },
    [ExplosionType.PIRATE_GUNPOWDER_BARREL] = {
        displayName = "Pirate Gunpowder Barrel",
        damageMultiplier = 0.3,
        explodePower = 2,
        explodeRadius = 2,
        explodeRays = 75,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 6 * BLOCK_SIZE,
        damageType = DamageType.GUNPOWDER_BARREL
    },
    [ExplosionType.DINO_CHARGE_I] = {
        displayName = "Dino Charge I",
        damageMultiplier = 0.7,
        explodePower = 8,
        explodeRays = 125,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 8 * BLOCK_SIZE
    },
    [ExplosionType.DINO_CHARGE_II] = {
        displayName = "Dino Charge II",
        damageMultiplier = 0.9,
        explodePower = 11,
        explodeRadius = 150,
        ignoreBlastProof = true,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 8 * BLOCK_SIZE
    },
    [ExplosionType.CARD] = {
        displayName = "Card",
        explodePower = 1.5,
        knockbackMultiplier = {
            horizontal = 1.2,
            vertical = 1.3
        },
        damageRadius = 6 * BLOCK_SIZE
    },
    [ExplosionType.GAUNTLETS_PUNCH] = {
        displayName = "Gauntlets Punch",
        damageMultiplier = 0.2,
        explodePower = 5.8,
        knockbackMultiplier = {
            horizontal = 1,
            vertical = 1.5
        },
        damageRadius = 3 * BLOCK_SIZE
    },
    [ExplosionType.HOT_AIR_BALLOON_TNT] = {
        displayName = "Balloon TNT",
        damageMultiplier = 1.15,
        explodePower = 3.15,
        explodeRadius = 2,
        knockbackMultiplier = {
            horizontal = 2.55,
            vertical = 3
        },
        damageRadius = 8 * BLOCK_SIZE
    },
    [ExplosionType.FIREBALL] = {
        displayName = "Fireball",
        damageMultiplier = 0.3,
        explodePower = 3.15,
        explodeRadius = 1,
        explodeRays = 75,
        firey = true,
        knockbackMultiplier = {
            horizontal = 1.25,
            vertical = 1
        },
        damageRadius = 5.5 * BLOCK_SIZE
    },
    [ExplosionType.WATER_BALLOON] = {
        displayName = "Water Balloon",
        damageMultiplier = 1,
        explodePower = 3.15,
        explodeRadius = 10,
        explodeRays = 75,
        firey = false,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2
        },
        damageRadius = 4 * BLOCK_SIZE,
        damageType = DamageType.WATER
    },
    [ExplosionType.FROST_BALLOON] = {
        displayName = "Frost Water Balloon",
        damageMultiplier = 0.7,
        explodePower = 3.15,
        explodeRadius = 10,
        explodeRays = 75,
        firey = false,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2
        },
        damageRadius = 4 * BLOCK_SIZE,
        damageType = DamageType.COLD_WATER
    },
    [ExplosionType.SLIME_BALLOON] = {
        displayName = "Slime Water Balloon",
        damageMultiplier = 0.7,
        explodePower = 10,
        explodeRadius = 10,
        explodeRays = 75,
        firey = false,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2
        },
        damageRadius = 4 * BLOCK_SIZE,
        damageType = DamageType.WATER
    },
    [ExplosionType.ROCKET_MISSILE] = {
        displayName = "Rocket Missile",
        damageMultiplier = 1.2,
        explodePower = 4.8,
        knockbackMultiplier = {
            horizontal = 2,
            vertical = 2.8
        },
        damageRadius = 6.5 * BLOCK_SIZE
    },
    [ExplosionType.LUCKYBLOCK_TNT] = {
        displayName = "TNT",
        damageMultiplier = 1,
        explodePower = 2,
        explodeRadius = 3,
        explodeRays = 75,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 4 * BLOCK_SIZE
    },
    [ExplosionType.GUIDED_MISSILE] = {
        displayName = "Guided Missile",
        damageMultiplier = 0.7,
        explodePower = 3.15,
        explodeRadius = 1,
        explodeRays = 75,
        damageRadius = 25,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        }
    },
    [ExplosionType.CARROT_ROCKET] = {
        displayName = "Carrot Rocket",
        damageMultiplier = 0.7,
        damageRadius = 15,
        explodePower = 13.5,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        }
    },
    [ExplosionType.BOBA] = {
        displayName = "Boba",
        explodePower = 0,
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        },
        damageRadius = 5 * BLOCK_SIZE
    },
    [ExplosionType.METEOR] = {
        displayName = "Meteor",
        damageMultiplier = 1,
        explodePower = 17,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 8 * BLOCK_SIZE
    },
    [ExplosionType.INVISIBLE_LANDMINE] = {
        displayName = "Invisible Landmine",
        damageMultiplier = 0.5,
        explodePower = 1.55,
        explodeRadius = 3,
        damageType = DamageType.INVISIBLE_LANDMINE,
        knockbackMultiplier = {
            horizontal = 1.5,
            vertical = 4.5
        },
        damageRadius = 4 * BLOCK_SIZE
    },
    [ExplosionType.HELICOPTER] = {
        displayName = "Minicopter Explosion",
        damageMultiplier = 2,
        explodePower = 4,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 5 * BLOCK_SIZE
    },
    [ExplosionType.UFO] = {
        displayName = "UFO Explosion",
        damageMultiplier = 3,
        explodePower = 10,
        explodeRays = 150,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 10 * BLOCK_SIZE
    },
    [ExplosionType.HELICOPTER_MISSILE] = {
        displayName = "Minicopter Missile",
        damageMultiplier = 0.7,
        explodePower = 3.15,
        explodeRadius = 1,
        explodeRays = 75,
        damageRadius = 25,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        }
    },
    [ExplosionType.PENGUIN] = {
        displayName = "Penguin Self-Destruct",
        damageMultiplier = 0.5,
        explodePower = 2.2,
        explodeRadius = 1,
        explodeRays = 35,
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        },
        explosionSound = GameSound.TNT_EXPLODE_1,
        damageRadius = 5.5 * BLOCK_SIZE
    },
    [ExplosionType.BOMBER_PENGUIN_EXPLOSION] = {
        displayName = "Penguin Self-Destruct",
        damageMultiplier = 1,
        explodePower = 6,
        explodeRadius = 10,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        explosionSound = GameSound.TNT_EXPLODE_1,
        damageRadius = 8 * BLOCK_SIZE,
        damageType = DamageType.BOMBER_PENGUIN
    },
    [ExplosionType.ULTRA_BOMBER_PENGUIN_EXPLOSION] = {
        displayName = "Penguin Self-Destruct",
        damageMultiplier = 1,
        explodePower = 8,
        explodeRadius = 10,
        damageType = DamageType.BOMBER_PENGUIN,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        explosionSound = GameSound.TNT_EXPLODE_1,
        damageRadius = 8 * BLOCK_SIZE
    },
    [ExplosionType.KING_PENGUIN_EXPLOSION] = {
        displayName = "King Penguin",
        damageMultiplier = 1,
        explodePower = 10,
        explodeRadius = 10,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        explosionSound = GameSound.TNT_EXPLODE_1,
        damageRadius = 10 * BLOCK_SIZE
    },
    [ExplosionType.ROCKET_BELT] = {
        displayName = "Rocket Belt",
        knockbackMultiplier = {
            horizontal = 1,
            vertical = 1
        },
        damageRadius = 3 * BLOCK_SIZE
    },
    [ExplosionType.TENNIS_BALL_EXPLOSION] = {
        displayName = "Tennis Ball",
        damageMultiplier = 0.5,
        explodePower = 10,
        damageType = DamageType.TENNIS_BALL,
        knockbackMultiplier = {
            horizontal = 1.5,
            vertical = 1.5
        },
        damageRadius = 4 * BLOCK_SIZE
    },
    [ExplosionType.C4_BOMB] = {
        displayName = "C4",
        damageMultiplier = 1,
        explodePower = 10,
        explodeRadius = 4,
        knockbackMultiplier = {
            horizontal = 1,
            vertical = 1
        },
        damageRadius = 8 * BLOCK_SIZE
    },
    [ExplosionType.EXPLOSIVE_TRAP] = {
        displayName = "Explosive Trap",
        damageMultiplier = 1,
        useBlockHealth = true,
        knockbackMultiplier = {
            horizontal = TrapperBalance.ExplosionHorizontalKnockback,
            vertical = TrapperBalance.ExplosionVerticalKnockback
        },
        explodePower = TrapperBalance.ExplosionBlockPower,
        explodeRadius = TrapperBalance.ExplosionRadius / BLOCK_SIZE,
        damageRadius = TrapperBalance.ExplosionRadius
    },
    [ExplosionType.EXPLODING_ARROW] = {
        displayName = "Exploding Arrow",
        damageMultiplier = 1,
        explodePower = 1.55,
        explodeRadius = 1,
        knockbackMultiplier = {
            horizontal = 1,
            vertical = 1
        },
        damageRadius = 2 * BLOCK_SIZE
    },
    [ExplosionType.TNT_BALLOON_TNT] = {
        displayName = "TNT Balloon TNT",
        damageMultiplier = 1,
        explodePower = 2,
        explodeRadius = 4,
        knockbackMultiplier = {
            horizontal = 1.5,
            vertical = 1.5
        },
        damageRadius = 4 * BLOCK_SIZE
    },
    [ExplosionType.TNT_WARS_CANNON_TNT] = {
        displayName = "TNT",
        damageMultiplier = 1,
        explodePower = 2,
        explodeRadius = 4,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 8 * BLOCK_SIZE
    },
    [ExplosionType.LAUNCHED_PLAYER] = {
        displayName = "Dragon Punch",
        explodePower = 1.55,
        explodeRadius = 3,
        knockbackMultiplier = {
            horizontal = 1.5,
            vertical = 1.5
        },
        damageRadius = 5 * BLOCK_SIZE
    },
    [ExplosionType.PUMPKIN_BOMB] = {
        displayName = "Pumpkin Bomb",
        damageMultiplier = 1,
        explodePower = 1.55,
        explodeRadius = 4,
        damageType = DamageType.PUMPKIN_BOMB,
        knockbackMultiplier = {
            horizontal = 1,
            vertical = 1
        },
        damageRadius = 5 * BLOCK_SIZE
    },
    [ExplosionType.HALLOWEEN_OBBY_FALLING_OBJECT] = {
        displayName = "Falling Object",
        explodePower = 1.55,
        explodeRadius = 3,
        knockbackMultiplier = {
            horizontal = 1.2,
            vertical = 1.2
        },
        damageRadius = 2 * BLOCK_SIZE
    },
    [ExplosionType.BLACKHOLE_BOMB] = {
        displayName = "Blackhole Bomb",
        damageMultiplier = 1,
        explodePower = 2,
        explodeRadius = 5,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 10 * BLOCK_SIZE
    },
    [ExplosionType.COSMIC_METEOR] = {
        displayName = "Cosmic Meteor",
        damageMultiplier = 1,
        explodePower = 2,
        explodeRadius = 4,
        knockbackMultiplier = {
            horizontal = 0.5,
            vertical = 0.5
        },
        damageRadius = 8 * BLOCK_SIZE
    },
    [ExplosionType.STAR] = {
        displayName = "Star",
        explodePower = 0,
        knockbackMultiplier = {
            horizontal = 1,
            vertical = 1
        },
        damageRadius = 5 * BLOCK_SIZE
    },
    [ExplosionType.HOT_POTATO] = {
        displayName = "Hot Potato",
        damageMultiplier = 3,
        explodePower = 4.1,
        explodeRadius = 6,
        knockbackMultiplier = {
            horizontal = 2.5,
            vertical = 2.5
        },
        damageRadius = 10 * BLOCK_SIZE
    },
    [ExplosionType.NEW_YEARS_PARTY_CANNON] = {
        displayName = "New Years Fireworks",
        damageMultiplier = 1,
        explodePower = 2,
        explodeRadius = 4,
        knockbackMultiplier = {
            horizontal = 5,
            vertical = 1
        },
        damageRadius = 8 * BLOCK_SIZE
    },
    [ExplosionType.RAINBOW] = {
        displayName = "Rainbow",
        explodePower = 1.5,
        knockbackMultiplier = {
            horizontal = 1.3,
            vertical = 1
        },
        damageRadius = 3 * BLOCK_SIZE
    },
    [ExplosionType.EASTER_EGG] = {
        displayName = "Easter",
        damageMultiplier = 1.2,
        explodePower = 4.8,
        damageType = DamageType.EASTER_EGG,
        knockbackMultiplier = {
            horizontal = 2,
            vertical = 2.8
        },
        damageRadius = 6 * BLOCK_SIZE
    },
    [ExplosionType.CURSED_GEM] = {
        displayName = "Cursed Gem",
        damageMultiplier = 2,
        explodePower = 3,
        explodeRadius = 4.5,
        ignoreBlastProof = true,
        knockbackMultiplier = {
            horizontal = 2.65,
            vertical = 2.5
        },
        damageRadius = 6 * BLOCK_SIZE,
        explosionSound = GameSound.WITCH_BROOM_CURSED_ITEM_EXPLOSION,
        explosionParticleColor = Color3.fromRGB(77, 3, 245)
    },
    [ExplosionType.FIREWORK_ROCKET] = {
        damageMultiplier = 1.2,
        explodePower = 4.5,
        firey = true,
        knockbackMultiplier = {
            horizontal = 2,
            vertical = 2.8
        },
        damageRadius = 6.5 * BLOCK_SIZE
    },
    [ExplosionType.COMET] = {
        displayName = "Comet",
        damageMultiplier = 1,
        explodePower = 17,
        knockbackMultiplier = {
            horizontal = 2,
            vertical = 1.5
        },
        damageRadius = 9 * BLOCK_SIZE
    },
    [ExplosionType.SOLAR_FLARE] = {
        damageMultiplier = 1.2,
        explodePower = 4.5,
        firey = true,
        knockbackMultiplier = {
            horizontal = 2,
            vertical = 1.5
        },
        damageRadius = 6 * BLOCK_SIZE
    },
    [ExplosionType.FIRECRACKER] = {
        damageMultiplier = 0.2,
        explodePower = 0,
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        },
        damageRadius = 5 * BLOCK_SIZE
    },
    [ExplosionType.CLUSTER_BOMB] = {
        displayName = "Cluster Bomb",
        explodePower = 0,
        knockbackMultiplier = {
            horizontal = 0.5,
            vertical = 0.5
        },
        damageRadius = 6 * BLOCK_SIZE,
        damageType = DamageType.CLUSTER_BOMB
    },
    [ExplosionType.CLUSTER_MINI_BOMB] = {
        displayName = "Cluster Mini Bomb",
        explodePower = 0,
        knockbackMultiplier = {
            horizontal = 0.2,
            vertical = 0.2
        },
        damageRadius = 10 * BLOCK_SIZE
    },
    [ExplosionType.TINKER] = {
        displayName = "Tinker",
        damageMultiplier = 1,
        explodePower = 1.65,
        explodeRadius = 6,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 8 * BLOCK_SIZE,
        explosionSound = GameSound.TINKER_EXPLODE
    },
    [ExplosionType.MAX_TINKER] = {
        displayName = "Tinker",
        damageMultiplier = 1.2,
        explodePower = 1.65,
        explodeRadius = 7,
        ignoreBlastProof = true,
        knockbackMultiplier = {
            horizontal = 2.25,
            vertical = 2.5
        },
        damageRadius = 9 * BLOCK_SIZE,
        explosionSound = GameSound.TINKER_EXPLODE
    },
    [ExplosionType.BALLISTA_PROJECTILE] = {
        displayName = "Explosive Arrow",
        damageMultiplier = 1,
        explodePower = 10,
        explodeRadius = 1,
        ignoreBlastProof = true,
        knockbackMultiplier = {
            horizontal = 1,
            vertical = 1
        },
        damageRadius = 2 * BLOCK_SIZE
    },
    [ExplosionType.SORCERER_EXPLOSION_1] = {
        displayName = "Explosive Comet",
        ignoreBlastProof = false,
        knockbackMultiplier = {
            horizontal = 0.8,
            vertical = 0.6
        },
        damageMultiplier = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).explosionDamageMultiplier,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).explosionDamageRadius,
        explodePower = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).explodePower,
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).explodeRadius,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_2] = {
        displayName = "Explosive Comet",
        ignoreBlastProof = false,
        knockbackMultiplier = {
            horizontal = 0.9,
            vertical = 0.7
        },
        damageMultiplier = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).explosionDamageMultiplier,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).explosionDamageRadius,
        explodePower = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).explodePower,
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).explodeRadius,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_3] = {
        displayName = "Explosive Comet",
        ignoreBlastProof = true,
        knockbackMultiplier = {
            horizontal = 1.1,
            vertical = 0.9
        },
        damageMultiplier = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).explosionDamageMultiplier,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).explosionDamageRadius,
        explodePower = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).explodePower,
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).explodeRadius,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_4] = {
        displayName = "Explosive Comet",
        ignoreBlastProof = true,
        knockbackMultiplier = {
            horizontal = 1.3,
            vertical = 1.1
        },
        damageMultiplier = SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).explosionDamageMultiplier,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).explosionDamageRadius,
        explodePower = SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).explodePower,
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).explodeRadius,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_5] = {
        displayName = "Explosive Comet",
        ignoreBlastProof = true,
        knockbackMultiplier = {
            horizontal = 1.55,
            vertical = 1.25
        },
        damageMultiplier = SorcererBalance.getSorcererTierData(SorcererTier.TIER_5).explosionDamageMultiplier,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_5).explosionDamageRadius,
        explodePower = SorcererBalance.getSorcererTierData(SorcererTier.TIER_5).explodePower,
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_5).explodeRadius,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_1_HUGE] = {
        displayName = "Explosive Comet",
        damageMultiplier = 0.6,
        explodePower = 1.5,
        ignoreBlastProof = false,
        knockbackMultiplier = {
            horizontal = 0.8,
            vertical = 0.6
        },
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).explodeRadius * 3,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).explodeRadius * 3,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_2_HUGE] = {
        displayName = "Explosive Comet",
        damageMultiplier = 0.7,
        explodePower = 3,
        ignoreBlastProof = false,
        knockbackMultiplier = {
            horizontal = 1.2,
            vertical = 0.8
        },
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).explodeRadius * 3,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).explodeRadius * 3,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_3_HUGE] = {
        displayName = "Explosive Comet",
        damageMultiplier = 0.8,
        explodePower = 5.5,
        ignoreBlastProof = true,
        knockbackMultiplier = {
            horizontal = 1.5,
            vertical = 1.2
        },
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).explodeRadius * 3,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).explosionDamageRadius * 3,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_FRAG_1] = {
        displayName = "Explosive Comet",
        damageMultiplier = 0.6,
        explodePower = 1.5,
        ignoreBlastProof = false,
        knockbackMultiplier = {
            horizontal = 0.8,
            vertical = 0.6
        },
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).explodeRadius,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).explodeRadius,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_FRAG_2] = {
        displayName = "Explosive Comet",
        damageMultiplier = 0.7,
        explodePower = 3,
        ignoreBlastProof = false,
        knockbackMultiplier = {
            horizontal = 1.2,
            vertical = 0.8
        },
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).explodeRadius,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).explosionDamageRadius,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_FRAG_3] = {
        displayName = "Explosive Comet",
        damageMultiplier = 0.8,
        explodePower = 5.5,
        ignoreBlastProof = true,
        knockbackMultiplier = {
            horizontal = 1.5,
            vertical = 1.2
        },
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).explodeRadius,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).explosionDamageRadius,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_FRAG_1_HUGE] = {
        displayName = "Explosive Comet",
        damageMultiplier = 0.6,
        explodePower = 1.5,
        ignoreBlastProof = false,
        knockbackMultiplier = {
            horizontal = 0.8,
            vertical = 0.6
        },
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).explodeRadius * 3,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).explosionDamageRadius * 3,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_FRAG_2_HUGE] = {
        displayName = "Explosive Comet",
        damageMultiplier = 0.7,
        explodePower = 3,
        ignoreBlastProof = false,
        knockbackMultiplier = {
            horizontal = 1.2,
            vertical = 0.8
        },
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).explodeRadius * 3,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).explosionDamageRadius * 3,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.SORCERER_EXPLOSION_FRAG_3_HUGE] = {
        displayName = "Explosive Comet",
        damageMultiplier = 0.8,
        explodePower = 5.5,
        ignoreBlastProof = true,
        knockbackMultiplier = {
            horizontal = 1.5,
            vertical = 1.2
        },
        explodeRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).explodeRadius * 3,
        damageRadius = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).explosionDamageRadius * 3,
        explosionSound = GameSound.SORCERER_PROJECTILE_HIT
    },
    [ExplosionType.EXPLOSIVE_TOOL_ENCHANT] = {
        damageMultiplier = 0.3,
        displayName = "Explosive Tool Enchant",
        explodePower = 3.15,
        explodeRadius = 0.8,
        explodeRays = 75,
        firey = false,
        knockbackMultiplier = {
            horizontal = 1.25,
            vertical = 1
        },
        damageRadius = 2 * BLOCK_SIZE,
        damageType = DamageType.EXPLOSIVE_TOOL_ENCHANT
    },
    [ExplosionType.EXPLODING_TANK_BLOCK] = {
        displayName = "Exploding Tank Block",
        explodeRadius = 8,
        explodePower = 3.15,
        damageMultiplier = 1.2,
        firey = true,
        knockbackMultiplier = {
            horizontal = 1.1,
            vertical = 1
        },
        damageRadius = ExplodingTankBlockUtil.RADIUS,
        damageType = DamageType.EXPLODING_TANK
    },
    [ExplosionType.SNOW_BOULDER] = {
        displayName = "Snow Boulder",
        blockedByBlocks = true,
        knockbackMultiplier = {
            horizontal = FrostyBalance.BOULDER_SPLASH_KNOCKBACK_HORIZONTAL,
            vertical = FrostyBalance.BOULDER_SPLASH_KNOCKBACK_VERTICAL
        },
        damageRadius = FrostyBalance.BOULDER_EXPLOSION_RADIUS,
        damageType = DamageType.SNOW_BOULDER
    },
    [ExplosionType.SANTA_PRESENT] = {
        displayName = "Santa's Present",
        blockedByBlocks = true,
        explodePower = 3,
        knockbackMultiplier = {
            horizontal = 0.3,
            vertical = 0.1
        },
        damageRadius = BLOCK_SIZE * 3
    }
}

return {
    getExplosionMeta = function(p1) -- getExplosionMeta | line: 840
        -- upvalues: t1 (copy)
        return t1[p1]
    end
}
