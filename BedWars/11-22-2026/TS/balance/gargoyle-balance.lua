-- https://lua.expert

local GargoyleType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "gargoyle", "gargoyle-type").GargoyleType

return {
    GargoyleBalance = {
        TYPE_STATS = {
            [GargoyleType.SMALL] = {
                modelScale = 0.5,
                damageMultiplier = 0.7,
                attackSpeedMultiplier = 0.85,
                walkSpeedMultiplier = 1.2,
                canPlaceTnt = true,
                canUseProjectiles = true,
                explodeOnDeath = false,
                capacityCost = 1,
                statuePoseLift = 0,
                maxHealth = {
                    ownerMultiplier = 0.5
                }
            },
            [GargoyleType.REGULAR] = {
                modelScale = 1,
                damageMultiplier = 0.9,
                attackSpeedMultiplier = 1,
                walkSpeedMultiplier = 1,
                canPlaceTnt = true,
                canUseProjectiles = true,
                explodeOnDeath = false,
                capacityCost = 1,
                statuePoseLift = 0,
                maxHealth = {
                    ownerMultiplier = 0.9
                }
            },
            [GargoyleType.GIANT] = {
                modelScale = 2,
                damageMultiplier = 1,
                attackSpeedMultiplier = 2,
                walkSpeedMultiplier = 0.7,
                canPlaceTnt = true,
                canUseProjectiles = true,
                explodeOnDeath = false,
                capacityCost = 2,
                statuePoseLift = 3,
                maxHealth = {
                    fixed = 200
                }
            }
        },
        JUMP_POWER = 6.2,
        MAX_STATUE_CAPACITY = 4,
        SPAWN_ANTICHEAT_GRACE = 2,
        KNOCKBACK_ANTICHEAT_GRACE = 1,
        PETRIFY_DURATION = 0.6,
        SWAP_DELAY = 1,
        STATUE_SELECT_MAX_DISTANCE = 150,
        STATUE_SELECT_MAX_RAY_DISTANCE = 15,
        BLOCK_RETURN_SEARCH_RADIUS = 3,
        STATUE_GROUND_SEARCH_DEPTH = 20,
        STATUE_VOID_SEARCH_DEPTH = 150,
        STATUE_FALL_GRAVITY_MULTIPLIER = 1.6,
        STATUE_FALL_MAX_SPEED = 160,
        BODY_STATUE_NAMETAG_RAISE = 0,
        PICKUP_RANGE = 5,
        PICKUP_CHECK_INTERVAL = 0.3,
        DEPOSIT_RANGE = 15,
        RUNNING_SPEED = 1,
        AIRBORNE_VERTICAL_SPEED = 3,
        MAX_HORIZONTAL_SPEED = 45,
        MOVEMENT_DISTANCE_TOLERANCE = 2,
        SWING_BLOCK_AFTER_FAST_MOVE = 1
    }
}
