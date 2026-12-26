-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local FrostyBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-balance").FrostyBalance
local MagicalGirlRapierBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "magical-girl-rapier-balance").MagicalGirlRapierBalance
local OwlBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "owl-balance-file").OwlBalance
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "sorcerer-balance")
local SorcererBalance, SorcererTier = v1.SorcererBalance, v1.SorcererTier
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "water-gun", "water-gun-util")
local WATER_GRAVITY, WATER_VELOCITY = v2.WATER_GRAVITY, v2.WATER_VELOCITY
local BlockKickerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "block-kicker", "block-kicker-kit-balance").BlockKickerKitBalance
local FrostyStaffUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "frosty-gun", "frosty-gun-util").FrostyStaffUtil
local NazarKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "nazar", "nazar-kit-balance").NazarKitBalance
local NinjaKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "ninja", "ninja-kit-balance").NinjaKitBalance
local VulcanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "vulcan", "vulcan-util").VulcanUtil
local CustomKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-util").CustomKitUtil
local HalloweenBalanceConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-balance-config").HalloweenBalanceConfig
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local SnowballLauncherUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "snowball-launcher", "snowball-launcher-util").SnowballLauncherUtil
local LassoUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "lasso", "lasso-util").LassoUtil
local GompyConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "gompy", "gompy-constants").GompyConstants
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ProjectileSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-skin-type").ProjectileSkin

local function createProjectileMeta(p1) -- line: 27
    return p1
end

local t1 = {
    arrow = {
        launchVelocity = 240,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactParticles = "default",
        arrow = true,
        combat = {
            damage = 18
        },
        knockbackMultiplier = {
            horizontal = 0.95
        }
    },
    iron_arrow = {
        launchVelocity = 240,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactParticles = "default",
        arrow = true,
        combat = {
            damage = 22
        },
        knockbackMultiplier = {
            horizontal = 0.95
        }
    },
    firework_arrow = {
        launchVelocity = 300,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        combat = {
            damage = 16
        },
        knockbackMultiplier = {
            horizontal = 0.95
        },
        fireworkExplosion = {
            damage = 12,
            radius = 12
        }
    },
    golden_arrow = {
        launchVelocity = 320,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "golden_arrow",
        arrow = true,
        combat = {
            damage = 30
        },
        knockbackMultiplier = {
            horizontal = 1.2
        }
    },
    golden_arrow_iron = {
        launchVelocity = 320,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "golden_arrow",
        arrow = true,
        combat = {
            damage = 34
        },
        knockbackMultiplier = {
            horizontal = 1.2
        }
    },
    crossbow_arrow = {
        launchVelocity = 400,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        impactParticles = "default",
        arrow = true,
        combat = {
            damage = 34,
            armorMultiplier = 0.9
        },
        knockbackMultiplier = {
            horizontal = 1.1
        }
    },
    crossbow_arrow_iron = {
        launchVelocity = 400,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        impactParticles = "default",
        arrow = true,
        combat = {
            damage = 38,
            armorMultiplier = 0.95
        },
        knockbackMultiplier = {
            horizontal = 1.1
        }
    },
    crossbow_firework_arrow = {
        launchVelocity = 400,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "firework_arrow",
        combat = {
            damage = 38,
            armorMultiplier = 0.95
        },
        knockbackMultiplier = {
            horizontal = 1.1
        },
        fireworkExplosion = {
            damage = 12,
            radius = 12
        }
    },
    tactical_crossbow_arrow = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        arrow = true,
        combat = {
            damage = 38,
            armorMultiplier = 0.95
        },
        knockbackMultiplier = {
            horizontal = 1.15
        },
        impactSound = { GameSound.NEW_ARROW_IMPACT }
    },
    tactical_crossbow_arrow_iron = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        arrow = true,
        combat = {
            damage = 44,
            armorMultiplier = 0.95
        },
        knockbackMultiplier = {
            horizontal = 1.15
        },
        impactSound = { GameSound.NEW_ARROW_IMPACT }
    },
    tactical_headhunter_arrow = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        arrow = true,
        combat = {
            damage = 60
        },
        knockbackMultiplier = {
            horizontal = 1.15
        }
    },
    tactical_headhunter_arrow_iron = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        arrow = true,
        combat = {
            damage = 63
        },
        knockbackMultiplier = {
            horizontal = 1.15
        }
    },
    tactical_crossbow_firework_arrow = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "firework_arrow",
        combat = {
            damage = 44,
            armorMultiplier = 0.95
        },
        knockbackMultiplier = {
            horizontal = 1.15
        },
        fireworkExplosion = {
            damage = 12,
            radius = 12
        }
    },
    sheriff_crossbow_arrow = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        canHitAllyPlayers = true,
        combat = {
            damage = 999,
            armorMultiplier = 0
        },
        knockbackMultiplier = {
            horizontal = 1.15
        }
    },
    telepearl = {
        launchVelocity = 120,
        gravitationalAcceleration = 70,
        ignoreMaxVelocityCheck = true,
        flightRotation = Vector3.new(0, 1.5707964, 0),
        impactParticles = "default"
    },
    zipline = {
        launchVelocity = 140,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        impactSound = { GameSound.FORTIFY_BLOCK }
    },
    fireball = {
        launchVelocity = 68,
        gravitationalAcceleration = 0,
        projectileModel = "fireball"
    },
    lasso = {
        launchVelocity = 200,
        gravitationalAcceleration = 135,
        predictionLifetimeSec = 0.8,
        lifetimeSec = 2,
        flightRotation = Vector3.new(0, 0, 0),
        hitscanRegionMultiplier = 2.5,
        wallHitscanRegionMultiplier = 0.75,
        returnDistance = 70,
        destroyOnReturnLerpFinished = false,
        skins = { "mummy", "wrangler_reindeer_lassy", "lifeguard", "gold_victorious_cowgirl", "platinum_victorious_cowgirl", "diamond_victorious_cowgirl", "emerald_victorious_cowgirl", "nightmare_victorious_cowgirl" },
        getProjectileOverridesFunction = function(p2) -- getProjectileOverridesFunction | line: 295
            -- upvalues: LassoUtil (copy)
            return LassoUtil.getProjectileOverrides(p2)
        end
    },
    lightning_strike = {
        launchVelocity = 120,
        gravitationalAcceleration = 50,
        flightRotation = Vector3.new(0, 1.5707964, 0),
        impactSound = { GameSound.WIZARD_LIGHTNING_LAND }
    },
    electric_orb = {
        launchVelocity = 20,
        gravitationalAcceleration = 0,
        lifetimeSec = 3,
        playerCollisionDisabled = true,
        collisionDisabled = true
    },
    turretBullet = {
        gravitationalAcceleration = 10,
        predictionLifetimeSec = 1.5,
        lifetimeSec = 1.5,
        launchVelocity = VulcanUtil.TURRET_BULLET_SPEED,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = VulcanUtil.TURRET_REMOTE_CONTROL_BULLET_DAMAGE,
            armorMultiplier = VulcanUtil.TURRET_BULLET_ARMOR_MULTIPLIER
        },
        knockbackMultiplier = {
            horizontal = 0.4
        }
    },
    turretArtilleryBullet = {
        gravitationalAcceleration = 10,
        predictionLifetimeSec = 1.5,
        lifetimeSec = 1.5,
        projectileModel = "turretBullet",
        launchVelocity = VulcanUtil.TURRET_BULLET_SPEED,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = VulcanUtil.TURRET_ARTILLERY_BULLET_DAMAGE,
            armorMultiplier = VulcanUtil.TURRET_BULLET_ARMOR_MULTIPLIER
        },
        knockbackMultiplier = {
            horizontal = 0.4
        }
    },
    autoTurretBullet = {
        launchVelocity = 260,
        gravitationalAcceleration = 10,
        predictionLifetimeSec = 1,
        lifetimeSec = 1,
        projectileModel = "turretBullet",
        combat = {
            damage = 40
        },
        knockbackMultiplier = {
            horizontal = 0.4
        }
    },
    deploy_spirit = {
        launchVelocity = 120,
        gravitationalAcceleration = 120,
        flightRotation = Vector3.new(0, 1.5707964, 0)
    },
    lantern_spirit = {
        launchVelocity = 120,
        gravitationalAcceleration = 120,
        flightRotation = Vector3.new(0, 1.5707964, 0),
        projectileModel = "deploy_spirit",
        lifetimeSec = 8
    },
    rocket_launcher_missile = {
        launchVelocity = 125,
        gravitationalAcceleration = 0.1,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        combat = {
            damage = 50
        },
        knockbackMultiplier = {
            horizontal = 1.6
        },
        impactSound = { GameSound.TNT_EXPLODE_1 }
    },
    impulse_grenade = {
        launchVelocity = 60,
        gravitationalAcceleration = 50
    },
    water_balloon = {
        launchVelocity = 60,
        gravitationalAcceleration = 50
    },
    slime_water_balloon = {
        launchVelocity = 60,
        gravitationalAcceleration = 50
    },
    frost_water_balloon = {
        launchVelocity = 60,
        gravitationalAcceleration = 50
    },
    smoke_grenade = {
        launchVelocity = 60,
        gravitationalAcceleration = 50
    },
    hot_potato = {
        launchVelocity = 100,
        gravitationalAcceleration = 50,
        flightRotation = Vector3.new(0, -0.15707964, 0)
    },
    stun_grenade = {
        launchVelocity = 120,
        gravitationalAcceleration = 60
    },
    glitch_stun_grenade = {
        launchVelocity = 120,
        gravitationalAcceleration = 60
    },
    sleep_splash_potion = {
        launchVelocity = 80,
        gravitationalAcceleration = 70
    },
    poison_splash_potion = {
        launchVelocity = 80,
        gravitationalAcceleration = 70
    },
    heal_splash_potion = {
        launchVelocity = 80,
        gravitationalAcceleration = 70
    },
    large_rock = {
        launchVelocity = 140,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        hitscanRegionMultiplier = 10,
        projectileModel = "large_rock_projectile",
        combat = {
            damage = 50
        },
        knockbackMultiplier = {
            horizontal = 3
        }
    },
    throwable_bridge = {
        launchVelocity = 140,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        impactSound = { GameSound.FORTIFY_BLOCK }
    },
    swap_ball = {
        launchVelocity = 140,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 3.1415927, 0)
    },
    banana_peel = {
        launchVelocity = 120,
        gravitationalAcceleration = 120,
        flightRotation = Vector3.new(0, 1.5707964, 0)
    },
    fisherman_bobber = {
        launchVelocity = 25,
        gravitationalAcceleration = 30,
        flightRotation = Vector3.new(1.5707964, 1.5707964, 1.5707964),
        useServerModel = true,
        allowPlayerNetworkOwnership = true,
        lifetimeSec = 60,
        predictionLifetimeSec = 0.8
    },
    ghost = {
        launchVelocity = 70,
        gravitationalAcceleration = 0,
        lifetimeSec = 3,
        predictionLifetimeSec = 1.75,
        hitscanRegionMultiplier = 2,
        combat = {
            damage = GompyConstants.baseGhostDamage,
            armorMultiplier = GompyConstants.ghostArmorMultiplier
        }
    },
    spear = {
        launchVelocity = 120,
        gravitationalAcceleration = 30,
        lifetimeSec = 4,
        flightRotation = Vector3.new(0, 1.5707964, 0),
        projectileModel = "spear",
        impactSound = { GameSound.FORTIFY_BLOCK }
    },
    oil_projectile = {
        launchVelocity = 140,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 1.5707964),
        projectileModel = "oil_projectile"
    },
    jack_oil_projectile = {
        launchVelocity = 140,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 1.5707964),
        projectileModel = "oil_projectile"
    },
    snowball = {
        launchVelocity = 240,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        combat = {
            damage = 1,
            noApplyDamageCooldown = true,
            damageType = DamageType.SNOWBALL
        },
        knockbackMultiplier = {
            horizontal = 0.8
        },
        impactSound = { GameSound.SNOWBALL_HIT }
    },
    fire_match = {
        launchVelocity = 80,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        combat = {
            damage = 1,
            noApplyDamageCooldown = true,
            damageType = DamageType.BURN
        },
        knockbackMultiplier = {
            disabled = true
        },
        impactSound = { GameSound.SNOWBALL_HIT }
    },
    cactus = {
        launchVelocity = 70,
        gravitationalAcceleration = 0,
        lifetimeSec = 0.2,
        predictionLifetimeSec = 0.2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        combat = {
            damage = 1,
            noApplyDamageCooldown = true,
            damageType = DamageType.SNOWBALL
        },
        knockbackMultiplier = {
            disabled = true
        },
        impactSound = { GameSound.CACTUS_ATTACH }
    },
    frozen_snowball = {
        launchVelocity = 240,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "frozen_snowball",
        getProjectileOverridesFunction = function() -- getProjectileOverridesFunction | line: 554
            -- upvalues: SnowballLauncherUtil (copy)
            return SnowballLauncherUtil.getProjectileOverrides()
        end,
        combat = {
            damage = 1,
            noApplyDamageCooldown = true,
            damageType = DamageType.SNOWBALL
        },
        knockbackMultiplier = {
            horizontal = 0.1,
            vertical = 0.1
        },
        impactSound = { GameSound.SNOWBALL_HIT }
    },
    rapid_frozen_snowball = {
        launchVelocity = 240,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "charged_frozen_snowball",
        getProjectileOverridesFunction = function() -- getProjectileOverridesFunction | line: 575
            -- upvalues: SnowballLauncherUtil (copy)
            return SnowballLauncherUtil.getProjectileOverrides()
        end,
        combat = {
            damage = 1,
            noApplyDamageCooldown = true,
            damageType = DamageType.SNOWBALL
        },
        knockbackMultiplier = {
            horizontal = 0.1,
            vertical = 0.1
        },
        impactSound = { GameSound.SNOWBALL_HIT }
    },
    mega_frozen_snowball = {
        launchVelocity = 240,
        gravitationalAcceleration = 100,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "mega_frozen_snowball",
        getProjectileOverridesFunction = function() -- getProjectileOverridesFunction | line: 596
            -- upvalues: SnowballLauncherUtil (copy)
            return SnowballLauncherUtil.getProjectileOverrides()
        end,
        combat = {
            damage = 50,
            noApplyDamageCooldown = true,
            damageType = DamageType.SNOWBALL
        },
        knockbackMultiplier = {
            horizontal = 0.8,
            vertical = 0.8
        },
        impactSound = { GameSound.SNOWBALL_HIT }
    },
    spread_frozen_snowball = {
        launchVelocity = 240,
        gravitationalAcceleration = 100,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "charged_frozen_snowball",
        getProjectileOverridesFunction = function() -- getProjectileOverridesFunction | line: 617
            -- upvalues: SnowballLauncherUtil (copy)
            return SnowballLauncherUtil.getProjectileOverrides()
        end,
        combat = {
            damage = 1,
            noApplyDamageCooldown = true,
            damageType = DamageType.SNOWBALL
        },
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        },
        impactSound = { GameSound.SNOWBALL_HIT }
    },
    frosted_snowball = {
        launchVelocity = 270,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        canHitBurningAllies = true,
        combat = {
            damage = 5,
            armorMultiplier = FrostyBalance.ARMOR_MULTIPLIER,
            damageType = DamageType.SNOWBALL
        },
        knockbackMultiplier = {
            horizontal = 0.1
        },
        impactSound = { GameSound.SNOWBALL_HIT }
    },
    blackhole_bomb = {
        launchVelocity = 120,
        gravitationalAcceleration = 120,
        flightRotation = Vector3.new(0, 1.5707964, 0),
        projectileModel = "blackhole_bomb"
    },
    popup_cube = {
        launchVelocity = 120,
        gravitationalAcceleration = 120,
        flightRotation = Vector3.new(0, 1.5707964, 0)
    },
    robbery_ball = {
        launchVelocity = 140,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 3.1415927, 0),
        combat = {
            damage = 5
        }
    },
    santa_bomb = {
        launchVelocity = 60,
        gravitationalAcceleration = 50
    },
    santa_bomb_siege = {
        launchVelocity = 60,
        gravitationalAcceleration = 50
    },
    throwing_knife = {
        launchVelocity = 170,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "throwing_knife",
        combat = {
            damage = 10
        },
        knockbackMultiplier = {
            horizontal = 0.2
        }
    },
    tornado_missile = {
        launchVelocity = 35,
        lifetimeSec = 2,
        keepProjectileOnHit = true,
        gravitationalAcceleration = 0,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        noArc = true,
        projectileModel = "tornado_missile",
        combat = {
            damage = 15,
            armorMultiplier = 0.9
        },
        knockbackMultiplier = {
            vertical = 2
        }
    },
    sword_wave = {
        launchVelocity = 80,
        useDirectAim = true,
        lifetimeSec = 2,
        gravitationalAcceleration = 0,
        flightRotation = Vector3.new(0, 0, 0),
        hitscanRegionMultiplier = 1.8,
        wallHitscanRegionMultiplier = 0.5,
        projectileModel = "sword_wave",
        combat = {
            damage = 21,
            armorMultiplier = 0.5,
            ignoreDamageCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 0.2,
            vertical = 0.2
        }
    },
    sword_wave1 = {
        launchVelocity = 80,
        useDirectAim = true,
        lifetimeSec = 2,
        hitscanRegionMultiplier = 3,
        wallHitscanRegionMultiplier = 0.5,
        gravitationalAcceleration = 0,
        flightRotation = Vector3.new(0, 0, 0),
        projectileModel = "sword_wave1",
        combat = {
            damage = 34,
            armorMultiplier = 0.5,
            ignoreDamageCooldown = true
        }
    },
    festive_sword_wave = {
        launchVelocity = 80,
        useDirectAim = true,
        lifetimeSec = 2,
        gravitationalAcceleration = 0,
        flightRotation = Vector3.new(0, 0, 0),
        hitscanRegionMultiplier = 1.8,
        wallHitscanRegionMultiplier = 0.5,
        projectileModel = "festive_sword_wave",
        combat = {
            damage = 21,
            armorMultiplier = 0.5,
            ignoreDamageCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 0.2,
            vertical = 0.2
        }
    },
    festive_sword_wave1 = {
        launchVelocity = 80,
        useDirectAim = true,
        lifetimeSec = 2,
        hitscanRegionMultiplier = 3,
        wallHitscanRegionMultiplier = 0.5,
        gravitationalAcceleration = 0,
        flightRotation = Vector3.new(0, 0, 0),
        projectileModel = "festive_sword_wave1",
        combat = {
            damage = 34,
            armorMultiplier = 0.5,
            ignoreDamageCooldown = true
        }
    },
    carrot_rocket = {
        launchVelocity = 120,
        gravitationalAcceleration = 50,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 1.5707964, 0),
        orbit = {
            timeTillMaxOrbit = 1,
            radius = 1
        }
    },
    boba_pearl = {
        launchVelocity = 230,
        gravitationalAcceleration = 90,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        hitscanRegionMultiplier = 1.1,
        impactSound = { GameSound.BOBA_IMPACT }
    },
    detonated_bomb = {
        launchVelocity = 180,
        gravitationalAcceleration = 90,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactSound = { GameSound.BOBA_IMPACT }
    },
    portal_projectile = {
        launchVelocity = 45,
        gravitationalAcceleration = 0,
        flightRotation = Vector3.new(-1.5707964, -1.5707964, -1.5707964),
        lifetimeSec = 2
    },
    grappling_hook_projectile = {
        launchVelocity = 140,
        gravitationalAcceleration = 0,
        lifetimeSec = 0.9,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(3.1415927, 1.5707964, 0),
        impactParticles = "default",
        returnDistance = 75,
        combat = {
            damage = 25
        },
        knockbackMultiplier = {
            horizontal = 0.95
        }
    },
    penguin_sniper_shot = {
        launchVelocity = 40,
        gravitationalAcceleration = 0,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(0, 0, 0),
        hitscanRegionMultiplier = 2,
        projectileModel = "carrot_rocket",
        impactParticles = "default",
        combat = {
            damage = 44,
            armorMultiplier = 0.95
        },
        knockbackMultiplier = {
            horizontal = 1.1
        }
    },
    penguin_ultra_sniper_shot = {
        launchVelocity = 60,
        gravitationalAcceleration = 0,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(0, 0, 0),
        hitscanRegionMultiplier = 2,
        projectileModel = "carrot_rocket",
        impactParticles = "default",
        combat = {
            damage = 66,
            armorMultiplier = 0.95
        },
        knockbackMultiplier = {
            horizontal = 1.1
        }
    },
    sticky_firework = {
        launchVelocity = 120,
        gravitationalAcceleration = 70,
        flightRotation = Vector3.new(0, 1.5707964, 0),
        combat = {
            damage = 1,
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            ignoreArmor = true
        }
    },
    dizzy_toad = {
        launchVelocity = 120,
        gravitationalAcceleration = 70,
        flightRotation = Vector3.new(0, 0, 0),
        combat = {
            damage = 1,
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            ignoreArmor = true
        }
    },
    tennis_ball = {
        launchVelocity = 180,
        gravitationalAcceleration = 35,
        lifetimeSec = 3,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactParticles = "default",
        armorMultiplier = 0.8,
        combat = {
            damage = 25
        },
        knockbackMultiplier = {
            horizontal = 1.3,
            vertical = 1.15
        },
        impactSound = { GameSound.SNOWBALL_HIT }
    },
    volley_arrow = {
        launchVelocity = 1,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactParticles = "default",
        noLaunchCooldownProtection = true,
        noAmmoValidation = true,
        ignoreMaxVelocityCheck = true,
        arrow = true,
        combat = {
            damage = 20,
            ignoreDamageTakenCooldown = true,
            noApplyDamageCooldown = true
        },
        knockbackMultiplier = {
            vertical = 0.02,
            horizontal = 0.05
        },
        impactSound = { GameSound.ARROW_HIT }
    },
    blunderbuss_bullet = {
        launchVelocity = 400,
        gravitationalAcceleration = 0,
        lifetimeSec = 3,
        impactParticles = "default",
        noAmmoValidation = true,
        combat = {
            damage = 20,
            ignoreDamageTakenCooldown = true,
            noApplyDamageCooldown = true
        },
        knockbackMultiplier = {
            vertical = 0.05,
            horizontal = 0.18
        }
    },
    glitch_snowball = {
        launchVelocity = 240,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        combat = {
            damage = 8
        },
        knockbackMultiplier = {
            horizontal = 0.7
        },
        impactSound = { GameSound.SPIRIT_EXPLODE }
    },
    glitch_popup_cube = {
        launchVelocity = 120,
        gravitationalAcceleration = 120,
        flightRotation = Vector3.new(0, 1.5707964, 0)
    },
    glitch_robbery_ball = {
        launchVelocity = 140,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 3.1415927, 0),
        combat = {
            damage = 5
        }
    },
    glitch_throwable_bridge = {
        launchVelocity = 140,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        impactSound = { GameSound.FORTIFY_BLOCK }
    },
    glitch_arrow = {
        launchVelocity = 100,
        gravitationalAcceleration = 80,
        lifetimeSec = 0.01,
        predictionLifetimeSec = 0.5,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        }
    },
    glitch_tactical_arrow = {
        launchVelocity = 60,
        gravitationalAcceleration = 0,
        lifetimeSec = 3,
        projectileModel = "raven",
        impactSound = { GameSound.SPIRIT_EXPLODE }
    },
    mage_spell_base = {
        launchVelocity = 160,
        gravitationalAcceleration = 0,
        flightRotation = Vector3.new(0, 0, 0),
        lifetimeSec = 2,
        predictionLifetimeSec = 1.75,
        combat = {
            damage = 20
        },
        knockbackMultiplier = {
            horizontal = 0.12
        },
        impactSound = { GameSound.VOLLEY_ARROW_HIT }
    },
    mage_spell_nature = {
        launchVelocity = 200,
        gravitationalAcceleration = 0,
        flightRotation = Vector3.new(0, 0, 0),
        lifetimeSec = 2,
        predictionLifetimeSec = 1.75,
        combat = {
            damage = 35,
            armorMultiplier = 0.7
        },
        knockbackMultiplier = {
            horizontal = 0.3
        },
        impactSound = { GameSound.VOLLEY_ARROW_HIT }
    },
    mage_spell_fire = {
        launchVelocity = 200,
        gravitationalAcceleration = 0,
        flightRotation = Vector3.new(0, 0, 0),
        lifetimeSec = 2,
        predictionLifetimeSec = 1.75,
        combat = {
            damage = 37,
            armorMultiplier = 0.7
        },
        knockbackMultiplier = {
            horizontal = 0.3
        },
        impactSound = { GameSound.VOLLEY_ARROW_HIT }
    },
    mage_spell_ice = {
        launchVelocity = 200,
        gravitationalAcceleration = 0,
        flightRotation = Vector3.new(0, 0, 0),
        lifetimeSec = 2,
        predictionLifetimeSec = 1.75,
        combat = {
            damage = 40,
            armorMultiplier = 0.3
        },
        knockbackMultiplier = {
            horizontal = 0.95
        },
        impactSound = { GameSound.VOLLEY_ARROW_HIT }
    },
    dragon_breath = {
        launchVelocity = 60,
        gravitationalAcceleration = 0,
        lifetimeSec = 3,
        projectileModel = "raven",
        impactSound = { GameSound.SPIRIT_EXPLODE }
    },
    deploy_skeleton = {
        predictionLifetimeSec = 1,
        launchVelocity = 80,
        gravitationalAcceleration = 30,
        flightRotation = Vector3.new(0, 1.5707964, 0)
    },
    deploy_chicken = {
        predictionLifetimeSec = 2,
        launchVelocity = 60,
        gravitationalAcceleration = 50,
        flightRotation = Vector3.new(0.7853982, 0, 0)
    },
    pumpkin_bomb_1 = {
        launchVelocity = 100,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 3.1415927, 0)
    },
    pumpkin_bomb_2 = {
        launchVelocity = 100,
        gravitationalAcceleration = 75,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 3.1415927, 0)
    },
    pumpkin_bomb_3 = {
        launchVelocity = 100,
        gravitationalAcceleration = 85,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 3.1415927, 0)
    },
    halloween_obby_falling_object = {
        launchVelocity = 60,
        lifetimeSec = 3,
        projectileModel = "large_rock_projectile",
        impactSound = { GameSound.STOMPER_HIT },
        combat = {
            damage = 30
        }
    },
    penguin_web = {
        launchVelocity = 100,
        gravitationalAcceleration = 85,
        lifetimeSec = 3,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 0, 0)
    },
    big_web = {
        launchVelocity = 100,
        gravitationalAcceleration = 85,
        lifetimeSec = 3,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 0, 0),
        projectileModel = "penguin_web",
        canHitAllyPlayers = true
    },
    glue_trap = {
        launchVelocity = 100,
        gravitationalAcceleration = 85,
        lifetimeSec = 3,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 0, 0)
    },
    glue_trap_charging = {
        launchVelocity = 100,
        gravitationalAcceleration = 85,
        lifetimeSec = 3,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 0, 0)
    },
    repair_tool = {
        launchVelocity = 120,
        gravitationalAcceleration = 85,
        lifetimeSec = 4,
        predictionLifetimeSec = 1.5,
        flightRotation = Vector3.new(0, 0, 0)
    },
    ice_fishing_bobber = {
        launchVelocity = 50,
        gravitationalAcceleration = 30,
        flightRotation = Vector3.new(1.5707964, 1.5707964, 1.5707964),
        lifetimeSec = 60,
        predictionLifetimeSec = 0.8,
        projectileModel = "fisherman_bobber"
    },
    meteor_shower = {
        launchVelocity = 120,
        gravitationalAcceleration = 120,
        flightRotation = Vector3.new(0, 1.5707964, 0)
    },
    star_projectile = {
        launchVelocity = 100,
        gravitationalAcceleration = 20,
        lifetimeSec = 4,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactParticles = "default",
        combat = {
            damage = 20,
            ignoreDamageTakenCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 0.95
        }
    },
    party_popper = {
        launchVelocity = 60,
        gravitationalAcceleration = 50
    },
    teleport_hat = {
        launchVelocity = 125,
        gravitationalAcceleration = 30,
        lifetimeSec = 3,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, -3.1415927, 0),
        canHitAllyPlayers = true,
        hitscanRegionMultiplier = 1.5
    },
    owl_projectile = {
        launchVelocity = 220,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.4,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        hitscanRegionMultiplier = 2,
        bypassShooterLock = true,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            armorMultiplier = 0.8,
            damage = OwlBalance.OWL_SHOOTING_DAMAGE
        },
        knockbackMultiplier = {
            horizontal = 1
        }
    },
    owl_projectile_WOOD = {
        launchVelocity = 220,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.4,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        hitscanRegionMultiplier = 2,
        bypassShooterLock = true,
        projectileModel = "owl_projectile",
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            armorMultiplier = 0.8,
            damage = OwlBalance.OWL_WOOD_DAMAGE
        },
        knockbackMultiplier = {
            horizontal = 1
        }
    },
    owl_projectile_STONE = {
        launchVelocity = 220,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.4,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        hitscanRegionMultiplier = 2,
        bypassShooterLock = true,
        projectileModel = "owl_projectile",
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            armorMultiplier = 0.8,
            damage = OwlBalance.OWL_STONE_DAMAGE
        },
        knockbackMultiplier = {
            horizontal = 1
        }
    },
    owl_projectile_IRON = {
        launchVelocity = 220,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.4,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        hitscanRegionMultiplier = 2,
        bypassShooterLock = true,
        projectileModel = "owl_projectile",
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            armorMultiplier = 0.8,
            damage = OwlBalance.OWL_IRON_DAMAGE
        },
        knockbackMultiplier = {
            horizontal = 1
        }
    },
    owl_projectile_DIAMOND = {
        launchVelocity = 220,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.4,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        hitscanRegionMultiplier = 2,
        bypassShooterLock = true,
        projectileModel = "owl_projectile",
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            armorMultiplier = 0.8,
            damage = OwlBalance.OWL_DIAMOND_DAMAGE
        },
        knockbackMultiplier = {
            horizontal = 1
        }
    },
    owl_projectile_EMERALD = {
        launchVelocity = 220,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.4,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        hitscanRegionMultiplier = 2,
        bypassShooterLock = true,
        projectileModel = "owl_projectile",
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            armorMultiplier = 0.8,
            damage = OwlBalance.OWL_EMERALD_DAMAGE
        },
        knockbackMultiplier = {
            horizontal = 1
        }
    },
    rainbow_arrow = {
        launchVelocity = 150,
        gravitationalAcceleration = 20,
        lifetimeSec = 4,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactParticles = "default",
        arrow = true,
        combat = {
            damage = 30,
            ignoreDamageTakenCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 0.95
        }
    },
    rainbow_bridge = {
        launchVelocity = 140,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactSound = { GameSound.FORTIFY_BLOCK }
    },
    rainbow_bridge_gadget = {
        launchVelocity = 140,
        gravitationalAcceleration = 65,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        collisionDisabled = true,
        projectileModel = "rainbow_bridge",
        impactSound = { GameSound.FORTIFY_BLOCK }
    },
    murderer_throwing_knife = {
        launchVelocity = 170,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "throwing_knife",
        canHitAllyPlayers = true,
        combat = {
            damage = 999
        },
        knockbackMultiplier = {
            horizontal = 0.2
        }
    },
    beehive_grenade = {
        launchVelocity = 60,
        gravitationalAcceleration = 50
    },
    sand_spear = {
        launchVelocity = 250,
        gravitationalAcceleration = 90,
        lifetimeSec = 8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactParticles = "default",
        impactSound = { GameSound.SAND_SPEAR_HIT },
        combat = {
            damage = 30,
            ignoreDamageTakenCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 1.5
        }
    },
    easter_egg = {
        launchVelocity = 120,
        gravitationalAcceleration = 60
    },
    flower_arrow = {
        launchVelocity = 240,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactParticles = "default",
        projectileModel = "arrow",
        arrow = true,
        combat = {
            damage = 16
        },
        knockbackMultiplier = {
            horizontal = 0.95
        }
    },
    flower_arrow_iron = {
        launchVelocity = 240,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactParticles = "default",
        projectileModel = "arrow",
        arrow = true,
        combat = {
            damage = 20
        },
        knockbackMultiplier = {
            horizontal = 0.95
        }
    },
    flower_crossbow_arrow = {
        launchVelocity = 400,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        impactParticles = "default",
        arrow = true,
        combat = {
            damage = 34,
            armorMultiplier = 0.95
        },
        knockbackMultiplier = {
            horizontal = 1.1
        }
    },
    flower_crossbow_arrow_iron = {
        launchVelocity = 400,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        impactParticles = "default",
        arrow = true,
        combat = {
            damage = 38,
            armorMultiplier = 0.95
        },
        knockbackMultiplier = {
            horizontal = 1.1
        }
    },
    flower_headhunter_arrow = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        arrow = true,
        combat = {
            damage = 55
        },
        knockbackMultiplier = {
            horizontal = 1.15
        },
        impactSound = { GameSound.NEW_ARROW_IMPACT }
    },
    flower_headhunter_arrow_iron = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        arrow = true,
        combat = {
            damage = 59
        },
        knockbackMultiplier = {
            horizontal = 1.15
        },
        impactSound = { GameSound.NEW_ARROW_IMPACT }
    },
    headhunter_arrow = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        arrow = true,
        combat = {
            damage = 55
        },
        knockbackMultiplier = {
            horizontal = 1.15
        }
    },
    headhunter_arrow_iron = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "arrow",
        arrow = true,
        combat = {
            damage = 59
        },
        knockbackMultiplier = {
            horizontal = 1.15
        }
    },
    headhunter_firework_arrow = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "firework_arrow",
        combat = {
            damage = 49
        },
        knockbackMultiplier = {
            horizontal = 1.15
        },
        fireworkExplosion = {
            damage = 12,
            radius = 12
        }
    },
    spirit_bridge = {
        launchVelocity = 140,
        lifetimeSec = 1.8,
        predictionLifetimeSec = 1,
        flightRotation = Vector3.new(0, -0.15707964, 0),
        gravitationalAcceleration = 3.5,
        showIndicatorAtAimingBeamHit = true,
        impactSound = { GameSound.SPIRIT_BRIDGE_PROJECTILE_LAND }
    },
    fork_trident_projectile = {
        launchVelocity = 90,
        gravitationalAcceleration = 0,
        playerCollisionDisabled = false,
        keepProjectileOnHit = true,
        hitscanRegionMultiplier = 1.5,
        returnDistance = 120,
        returnOnHit = true,
        predictionLifetimeSec = 1.3,
        lifetimeSec = 2.7,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        wallHitscanRegionMultiplier = 0.5,
        equipItemOnReturn = ItemType.FORK_TRIDENT,
        combat = {
            damage = 15,
            armorMultiplier = 0.2,
            ignoreDamageCooldown = true
        }
    },
    gumball = {
        launchVelocity = 80,
        gravitationalAcceleration = 40,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        impactParticles = "default",
        combat = {
            damage = 10
        },
        knockbackMultiplier = {
            horizontal = 0.95
        },
        impactSound = { GameSound.NEW_ARROW_IMPACT },
        hitSounds = {
            {
                GameSound.GUMBALL_LAUNCHER_SPLATTER_1,
                GameSound.GUMBALL_LAUNCHER_SPLATTER_2,
                GameSound.GUMBALL_LAUNCHER_SPLATTER_3
            }
        }
    },
    dark_ball = {
        launchVelocity = 240,
        gravitationalAcceleration = 0,
        lifetimeSec = 1.8,
        combat = {
            damage = 20,
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 1
        },
        impactSound = { GameSound.DARK_BOLT_HIT }
    },
    ghost_orb = {
        launchVelocity = 120,
        gravitationalAcceleration = 120,
        projectileModel = "ghost_orb"
    },
    block_kicker_block = {
        lifetimeSec = 8,
        launchVelocity = BlockKickerKitBalance.KICK_BLOCK_VELOCITY,
        gravitationalAcceleration = BlockKickerKitBalance.KICK_BLOCK_GRAVITATIONAL_ACCELERATION
    },
    frozen_fortress = {
        launchVelocity = 120,
        gravitationalAcceleration = 120,
        flightRotation = Vector3.new(0, 1.5707964, 0)
    },
    ninja_chakram_1 = {
        gravitationalAcceleration = 0,
        lifetimeSec = 20,
        flightRotation = Vector3.new(0, 0, 0),
        keepProjectileOnHit = true,
        returnOnHit = true,
        returnWithConstantVelocity = true,
        destroyOnReturnLerpFinished = true,
        spinAxis = Vector3.new(0, 0, -1),
        spinSpeed = 20,
        launchVelocity = NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        predictionLifetimeSec = NinjaKitBalance.CHAKRAM_RANGE_1 / NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        returnDistance = NinjaKitBalance.CHAKRAM_RANGE_1
    },
    ninja_chakram_2 = {
        gravitationalAcceleration = 0,
        lifetimeSec = 20,
        flightRotation = Vector3.new(0, 0, 0),
        keepProjectileOnHit = true,
        returnOnHit = true,
        returnWithConstantVelocity = true,
        destroyOnReturnLerpFinished = true,
        spinAxis = Vector3.new(0, 0, -1),
        spinSpeed = 20,
        launchVelocity = NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        predictionLifetimeSec = NinjaKitBalance.CHAKRAM_RANGE_2 / NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        returnDistance = NinjaKitBalance.CHAKRAM_RANGE_2
    },
    ninja_chakram_3 = {
        gravitationalAcceleration = 0,
        lifetimeSec = 20,
        flightRotation = Vector3.new(1.5707964, 0, 0),
        keepProjectileOnHit = true,
        returnOnHit = true,
        returnWithConstantVelocity = true,
        destroyOnReturnLerpFinished = true,
        spinAxis = Vector3.new(0, 0, -1),
        spinSpeed = 20,
        launchVelocity = NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        predictionLifetimeSec = NinjaKitBalance.CHAKRAM_RANGE_3 / NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        returnDistance = NinjaKitBalance.CHAKRAM_RANGE_3
    },
    ninja_chakram_4 = {
        gravitationalAcceleration = 0,
        lifetimeSec = 20,
        flightRotation = Vector3.new(1.5707964, 0, 0),
        keepProjectileOnHit = true,
        returnOnHit = true,
        returnWithConstantVelocity = true,
        destroyOnReturnLerpFinished = true,
        spinAxis = Vector3.new(0, 0, -1),
        spinSpeed = 20,
        launchVelocity = NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        predictionLifetimeSec = NinjaKitBalance.CHAKRAM_RANGE_4 / NinjaKitBalance.CHAKRAM_VELOCITY_MAX,
        returnDistance = NinjaKitBalance.CHAKRAM_RANGE_4
    },
    bananarang = {
        gravitationalAcceleration = 0,
        launchVelocity = 140,
        projectileModel = "bananarang",
        lifetimeSec = 20,
        predictionLifetimeSec = 0.5,
        keepProjectileOnHit = true,
        returnDistance = 48,
        returnOnHit = true,
        returnWithConstantVelocity = true,
        destroyOnReturnLerpFinished = true,
        spinAxis = Vector3.new(0, 0, -1),
        spinSpeed = 20
    },
    hero_magical_girl_scepter_projectile = {
        launchVelocity = 100,
        gravitationalAcceleration = 15,
        lifetimeSec = 2,
        predictionLifetimeSec = 0.75,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "hero_magical_girl_scepter_projectile",
        spinAxis = Vector3.new(0, -1, 0),
        spinSpeed = 10,
        noLaunchCooldownProtection = true,
        combat = {
            damage = 15,
            noApplyDamageCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        }
    },
    hero_magical_girl_scepter_multi_projectile = {
        launchVelocity = 100,
        gravitationalAcceleration = 15,
        lifetimeSec = 2,
        predictionLifetimeSec = 0.75,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "hero_magical_girl_scepter_projectile",
        spinAxis = Vector3.new(0, -1, 0),
        spinSpeed = 10,
        noLaunchCooldownProtection = true,
        combat = {
            damage = 15,
            noApplyDamageCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        }
    },
    villain_magical_girl_scepter_projectile = {
        launchVelocity = 150,
        gravitationalAcceleration = 10,
        lifetimeSec = 2,
        predictionLifetimeSec = 0.75,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "villain_magical_girl_scepter_projectile",
        spinAxis = Vector3.new(0, -1, 0),
        spinSpeed = 10,
        noLaunchCooldownProtection = true,
        combat = {
            damage = 18,
            noApplyDamageCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        }
    },
    villain_magical_girl_scepter_multi_projectile = {
        launchVelocity = 150,
        gravitationalAcceleration = 10,
        lifetimeSec = 2,
        predictionLifetimeSec = 0.75,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "villain_magical_girl_scepter_projectile",
        spinAxis = Vector3.new(0, -1, 0),
        spinSpeed = 10,
        noLaunchCooldownProtection = true,
        combat = {
            damage = 18,
            noApplyDamageCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        }
    },
    disco_grenade = {
        launchVelocity = 60,
        gravitationalAcceleration = 50
    },
    firework_projectile = {
        launchVelocity = 0.001,
        gravitationalAcceleration = 1,
        combat = {
            damage = 10
        }
    },
    firework_rocket_missile = {
        launchVelocity = 125,
        gravitationalAcceleration = 0.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        combat = {
            damage = 40
        },
        knockbackMultiplier = {
            horizontal = 1.6
        },
        impactSound = { GameSound.FIREBALL_EXPLODE }
    },
    hero_magical_girl_rapier_projectile = {
        launchVelocity = 400,
        gravitationalAcceleration = 2,
        lifetimeSec = 1.2,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        projectileModel = "hero_magical_girl_rapier_projectile",
        spinAxis = Vector3.new(0, -1, 0),
        spinSpeed = 20,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = MagicalGirlRapierBalance.PROJECTILE_DAMAGE
        },
        knockbackMultiplier = {
            horizontal = 0.1
        }
    },
    villain_magical_girl_rapier_projectile = {
        launchVelocity = 400,
        gravitationalAcceleration = 2,
        lifetimeSec = 1.2,
        predictionLifetimeSec = 1,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        firedFromServer = true,
        bypassShooterLock = true,
        projectileModel = "villain_magical_girl_rapier_projectile",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 20,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = MagicalGirlRapierBalance.PROJECTILE_DAMAGE
        },
        knockbackMultiplier = {
            horizontal = 0.1
        }
    },
    firecrackers = {
        launchVelocity = 150,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        combat = {
            damage = 1,
            noApplyDamageCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 0.8
        }
    },
    throwable_egg = {
        launchVelocity = 120,
        gravitationalAcceleration = 70,
        flightRotation = Vector3.new(0, 1.5707964, 0),
        impactParticles = "default",
        impactSound = { GameSound.EGG_EXPLOSION }
    },
    cluster_bomb = {
        launchVelocity = 120,
        gravitationalAcceleration = 120,
        flightRotation = Vector3.new(0, 1.5707964, 0)
    },
    party_hat_missile = {
        launchVelocity = 125,
        gravitationalAcceleration = 0.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        combat = {
            damage = 40
        },
        knockbackMultiplier = {
            horizontal = 1.6
        },
        impactSound = { GameSound.FIREBALL_EXPLODE }
    },
    harpoon_projectile = {
        launchVelocity = 160,
        gravitationalAcceleration = 10,
        predictionLifetimeSec = 0.463,
        lifetimeSec = 0.457,
        flightRotation = Vector3.new(0, 1.5707964, 0),
        showIndicatorAtAimingBeamHit = true
    },
    ballista_projectile = {
        launchVelocity = 1000,
        gravitationalAcceleration = 100,
        lifetimeSec = 0.8,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "ballista_projectile",
        combat = {
            damage = 15,
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true
        },
        knockbackMultiplier = {
            horizontal = 0.5
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = true,
            explosionType = ExplosionType.BALLISTA_PROJECTILE
        }
    },
    life_arrow = {
        launchVelocity = 240,
        gravitationalAcceleration = 35,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "life_arrow",
        impactParticles = "default",
        noAmmoValidation = true,
        arrow = true,
        combat = {
            damage = NazarKitBalance.LIFE_BOW_DAMAGE,
            damageType = DamageType.LIFE_ARROW,
            armorMultiplier = NazarKitBalance.LIFE_BOW_ARMOR_MULTIPLIER
        },
        knockbackMultiplier = {
            horizontal = 0.95
        },
        hitSounds = {
            {
                GameSound.LIFE_ARROW_HIT_1,
                GameSound.LIFE_ARROW_HIT_2
            }
        }
    },
    life_crossbow_arrow = {
        launchVelocity = 400,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "life_arrow",
        impactParticles = "default",
        noAmmoValidation = true,
        arrow = true,
        combat = {
            damage = NazarKitBalance.LIFE_CROSSBOW_DAMAGE,
            damageType = DamageType.LIFE_ARROW,
            armorMultiplier = NazarKitBalance.LIFE_CROSSBOW_ARMOR_MULTIPLIER
        },
        knockbackMultiplier = {
            horizontal = 1.1
        },
        hitSounds = {
            {
                GameSound.LIFE_ARROW_HIT_1,
                GameSound.LIFE_ARROW_HIT_2
            }
        }
    },
    life_headhunter_arrow = {
        launchVelocity = 500,
        gravitationalAcceleration = 35,
        lifetimeSec = 2,
        predictionLifetimeSec = 1.1,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        projectileModel = "life_arrow",
        arrow = true,
        combat = {
            damage = NazarKitBalance.LIFE_HEADHUNTER_DAMAGE,
            damageType = DamageType.LIFE_ARROW,
            armorMultiplier = NazarKitBalance.LIFE_HEADHUNTER_ARMOR_MULTIPLIER
        },
        knockbackMultiplier = {
            horizontal = 1.15
        },
        hitSounds = {
            {
                GameSound.LIFE_ARROW_HIT_1,
                GameSound.LIFE_ARROW_HIT_2
            }
        }
    },
    sorcerer_projectile_1 = {
        launchVelocity = 1000,
        gravitationalAcceleration = 0,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "sorcerer_projectile_1",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 1.2,
        lifetimeSec = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).projectileLifetime,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).projectileOnHitDamage
        },
        knockbackMultiplier = {
            horizontal = 0.3,
            vertical = 0.1
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            removeDefaultExplosionEffect = true,
            explosionType = ExplosionType.SORCERER_EXPLOSION_1
        }
    },
    sorcerer_projectile_2 = {
        launchVelocity = 1000,
        gravitationalAcceleration = 0,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "sorcerer_projectile_2",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 1.2,
        lifetimeSec = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).projectileLifetime,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).projectileOnHitDamage
        },
        knockbackMultiplier = {
            horizontal = 0.5,
            vertical = 0.2
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            removeDefaultExplosionEffect = true,
            explosionType = ExplosionType.SORCERER_EXPLOSION_2
        }
    },
    sorcerer_projectile_3 = {
        launchVelocity = 1000,
        gravitationalAcceleration = 0,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "sorcerer_projectile_3",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 1.2,
        lifetimeSec = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).projectileLifetime,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).projectileOnHitDamage
        },
        knockbackMultiplier = {
            horizontal = 0.8,
            vertical = 0.3
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            removeDefaultExplosionEffect = true,
            explosionType = ExplosionType.SORCERER_EXPLOSION_3
        }
    },
    sorcerer_projectile_4 = {
        launchVelocity = 1000,
        gravitationalAcceleration = 0,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "sorcerer_projectile_3",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 1.2,
        lifetimeSec = SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).projectileLifetime,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).projectileOnHitDamage
        },
        knockbackMultiplier = {
            horizontal = 0.8,
            vertical = 0.3
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            removeDefaultExplosionEffect = true,
            explosionType = ExplosionType.SORCERER_EXPLOSION_3
        }
    },
    sorcerer_projectile_5 = {
        launchVelocity = 1000,
        gravitationalAcceleration = 0,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "sorcerer_projectile_3",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 1.2,
        lifetimeSec = SorcererBalance.getSorcererTierData(SorcererTier.TIER_5).projectileLifetime,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = SorcererBalance.getSorcererTierData(SorcererTier.TIER_5).projectileOnHitDamage
        },
        knockbackMultiplier = {
            horizontal = 0.8,
            vertical = 0.3
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            removeDefaultExplosionEffect = true,
            explosionType = ExplosionType.SORCERER_EXPLOSION_3
        }
    },
    sorcerer_projectile_1_halloween = {
        launchVelocity = 1000,
        gravitationalAcceleration = 0,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "sorcerer_projectile_1_halloween",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 1.2,
        lifetimeSec = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).projectileLifetime,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = HalloweenBalanceConfig.PROJECTILE_ON_HIT_DMG_TIER_1_HALLOWEEN,
            damageType = DamageType.DEATH_ADDER_HALLOWEEN
        },
        knockbackMultiplier = {
            horizontal = 0.3,
            vertical = 0.1
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            removeDefaultExplosionEffect = true,
            explosionType = ExplosionType.SORCERER_EXPLOSION_1
        }
    },
    sorcerer_projectile_2_halloween = {
        launchVelocity = 1000,
        gravitationalAcceleration = 0,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "sorcerer_projectile_2_halloween",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 1.2,
        lifetimeSec = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).projectileLifetime,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = HalloweenBalanceConfig.PROJECTILE_ON_HIT_DMG_TIER_2_HALLOWEEN,
            damageType = DamageType.DEATH_ADDER_HALLOWEEN
        },
        knockbackMultiplier = {
            horizontal = 0.5,
            vertical = 0.2
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            removeDefaultExplosionEffect = true,
            explosionType = ExplosionType.SORCERER_EXPLOSION_2
        }
    },
    sorcerer_projectile_3_halloween = {
        launchVelocity = 1000,
        gravitationalAcceleration = 0,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "sorcerer_projectile_3_halloween",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 1.2,
        lifetimeSec = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).projectileLifetime,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = HalloweenBalanceConfig.PROJECTILE_ON_HIT_DMG_TIER_3_HALLOWEEN,
            damageType = DamageType.DEATH_ADDER_HALLOWEEN
        },
        knockbackMultiplier = {
            horizontal = 0.8,
            vertical = 0.3
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            removeDefaultExplosionEffect = true,
            explosionType = ExplosionType.SORCERER_EXPLOSION_3
        }
    },
    sorcerer_projectile_1_halloween_huge = {
        launchVelocity = 1000,
        gravitationalAcceleration = 0,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "sorcerer_projectile_1_halloween_huge",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 1.2,
        lifetimeSec = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).projectileLifetime,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = HalloweenBalanceConfig.PROJECTILE_ON_HIT_DMG_TIER_1_HALLOWEEN + HalloweenBalanceConfig.PROJECTILE_ON_HIT_DMG_TIER_1_HALLOWEEN * HalloweenBalanceConfig.DEATH_ADDER_HUGE_SHOT_DAMAGE_PERCENT / 100,
            damageType = DamageType.DEATH_ADDER_HALLOWEEN
        },
        knockbackMultiplier = {
            horizontal = 0.3,
            vertical = 0.1
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            removeDefaultExplosionEffect = true,
            explosionType = ExplosionType.SORCERER_EXPLOSION_1_HUGE
        }
    },
    sorcerer_projectile_2_halloween_huge = {
        launchVelocity = 1000,
        gravitationalAcceleration = 0,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "sorcerer_projectile_2_halloween_huge",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 1.2,
        lifetimeSec = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).projectileLifetime,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = HalloweenBalanceConfig.PROJECTILE_ON_HIT_DMG_TIER_2_HALLOWEEN + HalloweenBalanceConfig.PROJECTILE_ON_HIT_DMG_TIER_2_HALLOWEEN * HalloweenBalanceConfig.DEATH_ADDER_HUGE_SHOT_DAMAGE_PERCENT / 100,
            damageType = DamageType.DEATH_ADDER_HALLOWEEN
        },
        knockbackMultiplier = {
            horizontal = 0.5,
            vertical = 0.2
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            removeDefaultExplosionEffect = true,
            explosionType = ExplosionType.SORCERER_EXPLOSION_2_HUGE
        }
    },
    sorcerer_projectile_3_halloween_huge = {
        launchVelocity = 1000,
        gravitationalAcceleration = 0,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, -1.5707964, 0),
        projectileModel = "sorcerer_projectile_3_halloween_huge",
        spinAxis = Vector3.new(-1, 0, 0),
        spinSpeed = 1.2,
        lifetimeSec = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).projectileLifetime,
        combat = {
            noApplyDamageCooldown = true,
            ignoreDamageTakenCooldown = true,
            damage = HalloweenBalanceConfig.PROJECTILE_ON_HIT_DMG_TIER_3_HALLOWEEN + HalloweenBalanceConfig.PROJECTILE_ON_HIT_DMG_TIER_3_HALLOWEEN * HalloweenBalanceConfig.DEATH_ADDER_HUGE_SHOT_DAMAGE_PERCENT / 100,
            damageType = DamageType.DEATH_ADDER_HALLOWEEN
        },
        knockbackMultiplier = {
            horizontal = 0.8,
            vertical = 0.3
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            removeDefaultExplosionEffect = true,
            explosionType = ExplosionType.SORCERER_EXPLOSION_3_HUGE
        }
    },
    pit = {
        launchVelocity = 100,
        gravitationalAcceleration = 85,
        lifetimeSec = 3,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(0, 0, 0)
    },
    spider_web_projectile = {
        launchVelocity = 400,
        gravitationalAcceleration = 0,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactParticles = "default",
        combat = {
            damage = 12
        },
        knockbackMultiplier = {
            disabled = true
        }
    },
    spider_web_bridge = {
        launchVelocity = 800,
        gravitationalAcceleration = 0,
        lifetimeSec = 1,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        bypassShooterLock = true,
        flightRotation = Vector3.new(0, 0, 0),
        projectileModel = "spider_web_bridge",
        impactSound = { GameSound.SPIDER_WEB_BRIDGE_IMPACT }
    },
    attack_spirit = {
        launchVelocity = 100,
        gravitationalAcceleration = 80,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        showIndicatorAtAimingBeamHit = true,
        customHitIndicator = "spirit_summoner",
        canHitAllyPlayers = true,
        projectileModel = "attack_spirit",
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        },
        skins = { ProjectileSkin.UMA_EASTER_ATTACK_SPIRIT }
    },
    heal_spirit = {
        launchVelocity = 100,
        gravitationalAcceleration = 80,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        showIndicatorAtAimingBeamHit = true,
        customHitIndicator = "spirit_summoner",
        canHitAllyPlayers = true,
        projectileModel = "heal_spirit",
        knockbackMultiplier = {
            horizontal = 0,
            vertical = 0
        },
        skins = { ProjectileSkin.UMA_EASTER_HEAL_SPIRIT }
    },
    watermelon_seed = {
        launchVelocity = 330,
        flightRotation = Vector3.new(1.5707964, 0, 0),
        gravitationalAcceleration = 10,
        lifetimeSec = 2,
        impactParticles = "default",
        impactSound = { GameSound.BOBA_IMPACT },
        combat = {
            damage = 10
        },
        knockbackMultiplier = {
            disabled = true
        }
    },
    water = {
        launchVelocity = 180,
        gravitationalAcceleration = 10,
        lifetimeSec = 2,
        impactParticles = "splash",
        canHitAllyPlayers = true,
        combat = {
            damage = 4,
            damageType = DamageType.WATER
        },
        knockbackMultiplier = {
            horizontal = 0.6,
            vertical = 0.6
        },
        impactSound = {
            GameSound.WATER_HIT_1,
            GameSound.WATER_HIT_2,
            GameSound.WATER_HIT_3,
            GameSound.WATER_HIT_4
        }
    },
    water_bullet = {
        launchVelocity = 180,
        gravitationalAcceleration = 10,
        lifetimeSec = 2,
        impactParticles = "splash",
        projectileModel = "water",
        combat = {
            damage = 8,
            damageType = DamageType.WATER
        },
        knockbackMultiplier = {
            horizontal = 0.6,
            vertical = 0.6
        },
        impactSound = {
            GameSound.WATER_HIT_1,
            GameSound.WATER_HIT_2,
            GameSound.WATER_HIT_3,
            GameSound.WATER_HIT_4
        }
    },
    single_water_bullet = {
        launchVelocity = 180,
        gravitationalAcceleration = 10,
        lifetimeSec = 2,
        impactParticles = "splash",
        projectileModel = "water",
        combat = {
            damage = 14,
            damageType = DamageType.WATER
        },
        knockbackMultiplier = {
            disabled = true
        },
        impactSound = {
            GameSound.WATER_HIT_1,
            GameSound.WATER_HIT_2,
            GameSound.WATER_HIT_3,
            GameSound.WATER_HIT_4
        }
    },
    slime_water_bullet = {
        launchVelocity = 180,
        gravitationalAcceleration = 10,
        lifetimeSec = 2,
        impactParticles = "slime_splash",
        combat = {
            damage = 7,
            damageType = DamageType.WATER
        },
        knockbackMultiplier = {
            horizontal = 0.6,
            vertical = 0.6
        },
        impactSound = {
            GameSound.WATER_HIT_1,
            GameSound.WATER_HIT_2,
            GameSound.WATER_HIT_3,
            GameSound.WATER_HIT_4
        }
    },
    slime_single_water_bullet = {
        launchVelocity = 180,
        gravitationalAcceleration = 10,
        lifetimeSec = 2,
        impactParticles = "slime_splash",
        projectileModel = "slime_water_bullet",
        combat = {
            damage = 12,
            damageType = DamageType.WATER
        },
        knockbackMultiplier = {
            disabled = true
        },
        impactSound = {
            GameSound.WATER_HIT_1,
            GameSound.WATER_HIT_2,
            GameSound.WATER_HIT_3,
            GameSound.WATER_HIT_4
        }
    },
    frost_water_bullet = {
        launchVelocity = 180,
        gravitationalAcceleration = 10,
        lifetimeSec = 2,
        impactParticles = "splash",
        combat = {
            damage = 7,
            damageType = DamageType.WATER
        },
        knockbackMultiplier = {
            horizontal = 0.6,
            vertical = 0.6
        },
        impactSound = {
            GameSound.WATER_HIT_1,
            GameSound.WATER_HIT_2,
            GameSound.WATER_HIT_3,
            GameSound.WATER_HIT_4
        }
    },
    frost_single_water_bullet = {
        launchVelocity = 180,
        gravitationalAcceleration = 10,
        lifetimeSec = 2,
        impactParticles = "splash",
        projectileModel = "frost_water_bullet",
        combat = {
            damage = 12,
            damageType = DamageType.WATER
        },
        knockbackMultiplier = {
            disabled = true
        },
        impactSound = {
            GameSound.WATER_HIT_1,
            GameSound.WATER_HIT_2,
            GameSound.WATER_HIT_3,
            GameSound.WATER_HIT_4
        }
    },
    water_stream = {
        lifetimeSec = 1,
        impactParticles = "splash",
        canHitAllyPlayers = true,
        launchVelocity = WATER_VELOCITY,
        gravitationalAcceleration = WATER_GRAVITY,
        combat = {
            damage = 4
        },
        knockbackMultiplier = {
            horizontal = 0.6,
            vertical = 0.6
        },
        impactSound = {
            GameSound.WATER_HIT_1,
            GameSound.WATER_HIT_2,
            GameSound.WATER_HIT_3,
            GameSound.WATER_HIT_4
        }
    },
    custom_kit_projectile = {
        launchVelocity = 400,
        gravitationalAcceleration = 0,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        impactParticles = "default",
        combat = {
            damage = 1
        },
        knockbackMultiplier = {
            disabled = true
        },
        getProjectileOverridesFunction = function(p3) -- getProjectileOverridesFunction | line: 2449
            -- upvalues: CustomKitUtil (copy)
            return CustomKitUtil.getProjectileOverrides(p3)
        end
    },
    frosty_snowball_1 = {
        launchVelocity = 280,
        gravitationalAcceleration = 0,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        combat = {
            damage = 17,
            noApplyDamageCooldown = false,
            armorMultiplier = FrostyStaffUtil.MIST_DAMAGE_ARMOR_MULTIPLIER,
            damageType = DamageType.SNOWBALL
        },
        knockbackMultiplier = {
            horizontal = 0.6
        },
        impactSound = { GameSound.SNOWBALL_HIT }
    },
    frosty_snowball_2 = {
        launchVelocity = 280,
        gravitationalAcceleration = 0,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        combat = {
            damage = 34,
            noApplyDamageCooldown = false,
            armorMultiplier = FrostyStaffUtil.MIST_DAMAGE_ARMOR_MULTIPLIER,
            damageType = DamageType.SNOWBALL
        },
        knockbackMultiplier = {
            horizontal = 0.8
        },
        impactSound = { GameSound.SNOWBALL_HIT }
    },
    frosty_snowball_3 = {
        launchVelocity = 280,
        gravitationalAcceleration = 0,
        lifetimeSec = 2.8,
        predictionLifetimeSec = 2,
        flightRotation = Vector3.new(-1.5707964, 0, 0),
        combat = {
            damage = 50,
            noApplyDamageCooldown = false,
            armorMultiplier = FrostyStaffUtil.MIST_DAMAGE_ARMOR_MULTIPLIER,
            damageType = DamageType.SNOWBALL
        },
        knockbackMultiplier = {
            horizontal = 0.8
        },
        impactSound = { GameSound.SNOWBALL_HIT }
    },
    explosive_present = {
        launchVelocity = 100,
        gravitationalAcceleration = 40,
        lifetimeSec = 1.5,
        predictionLifetimeSec = 1,
        firedFromServer = true,
        projectileModel = "explosive_present",
        combat = {
            damage = 10
        },
        knockbackMultiplier = {
            horizontal = 0.3,
            vertical = 0.1
        },
        explosive = {
            explodeOnImpact = true,
            explodeOnLifetimeEnd = true,
            destroyMapBlocks = false,
            explosionType = ExplosionType.SANTA_PRESENT
        }
    }
}
local t8 = {}

for _, v3 in pairs(t1) do
    local combat = v3.combat

    if combat ~= nil then
        combat = combat.damageType
    end

    if combat ~= nil then
        t8[combat] = true
    end
end

local t9 = {}
local v4 = #t9

for v5 in t8 do
    v4 += 1
    t9[v4] = v5
end

t9[v4 + 1] = DamageType.PROJECTILE

return {
    ProjectileMeta = t1,
    ProjectileDamageTypes = t9
}
