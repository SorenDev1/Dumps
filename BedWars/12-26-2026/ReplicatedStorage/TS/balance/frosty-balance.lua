-- https://lua.expert

local BLOCK_SIZE = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE

return {
    FrostyBalance = {
        GIVE_COOLDOWN = 3,
        MAX_SNOWBALLS = 64,
        KEEP_ON_DEATH_SHARE = 0.5,
        EXTINGUISH_RADIUS = 1,
        SELF_EXTINGUISH_RANGE = 5,
        SHOP_SNOWBALL_AMOUNT = 4,
        SHOP_SNOWBALL_PRICE = 12,
        ARMOR_MULTIPLIER = 0.35,
        SLOW_PER_STACK = 0.13,
        SLOW_MAX_STACKS = 3,
        SLOW_DURATION = 1.5,
        ARMOR_LOSS_PER_STACK = 0.07,
        ARMOR_LOSS_MAX_STACKS = 3,
        ARMOR_LOSS_DURATION = 4,
        BOULDER_SNOWBALL_COST = 10,
        BOULDER_SNOWBALL_DROP = 5,
        BOULDER_SNOWBALL_DROP_LIFETIME = 10,
        BOULDER_COOLDOWN = 16,
        BOULDER_EXPLOSION_RADIUS = BLOCK_SIZE * 4,
        BOULDER_DIRECT_DAMAGE = 20,
        BOULDER_SPLASH_DAMAGE = 10,
        BOULDER_KNOCKBACK_HORIZONTAL = 2.1,
        BOULDER_KNOCKBACK_VERTICAL = 1.5,
        BOULDER_SPLASH_KNOCKBACK_HORIZONTAL = 1.25,
        BOULDER_SPLASH_KNOCKBACK_VERTICAL = 1,
        BOULDER_SPEED = 45,
        BOULDER_MAX_DISTANCE = BLOCK_SIZE * 20,
        BOULDER_RADIUS = 2.5,
        BOULDER_START_SIZE = 0.5,
        BOULDER_MAX_SIZE = 1.5,
        BOULDER_MAX_FROST_STACKS = 3,
        BOULDER_GRAVITY = 120
    }
}
