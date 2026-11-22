-- https://lua.expert

local ProjectileSkin = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-skin-type").ProjectileSkin
local t1 = {
    [ProjectileSkin.MUMMY_LASSO] = {
        projectileType = "lasso",
        modelName = "lasso_mummy"
    },
    [ProjectileSkin.WRANGLER_REINDEER_LASSO] = {
        projectileType = "lasso",
        modelName = "lasso_wrangler_reindeer_lassy"
    },
    [ProjectileSkin.GOLD_VICTORIOUS_TRITON] = {
        projectileType = "harpoon_projectile",
        modelName = "victorious_gold_triton"
    },
    [ProjectileSkin.PLATINUM_VICTORIOUS_TRITON] = {
        projectileType = "harpoon_projectile",
        modelName = "victorious_platinum_triton"
    },
    [ProjectileSkin.DIAMOND_VICTORIOUS_TRITON] = {
        projectileType = "harpoon_projectile",
        modelName = "victorious_diamond_triton"
    },
    [ProjectileSkin.EMERALD_VICTORIOUS_TRITON] = {
        projectileType = "harpoon_projectile",
        modelName = "victorious_emerald_triton"
    },
    [ProjectileSkin.NIGHTMARE_VICTORIOUS_TRITON] = {
        projectileType = "harpoon_projectile",
        modelName = "victorious_nightmare_triton"
    },
    [ProjectileSkin.DEMON_TRITON] = {
        projectileType = "harpoon_projectile",
        modelName = "demon_triton"
    },
    [ProjectileSkin.UMA_EASTER_ATTACK_SPIRIT] = {
        projectileType = "attack_spirit",
        modelName = "attack_spirit_easter"
    },
    [ProjectileSkin.UMA_EASTER_HEAL_SPIRIT] = {
        projectileType = "heal_spirit",
        modelName = "heal_spirit_easter"
    },
    [ProjectileSkin.LIFEGUARD_LASSO] = {
        projectileType = "lasso",
        modelName = "lasso_lifeguard"
    },
    [ProjectileSkin.SPIRIT_AGNI_CLUSTER_BOMB] = {
        projectileType = "cluster_bomb",
        modelName = "spirit_grenade"
    },
    [ProjectileSkin.GHOST_CHROMA] = {
        projectileType = "ghost",
        modelName = "ghost_chroma"
    }
}

return {
    getProjectileSkinMeta = function(p1) -- getProjectileSkinMeta | line: 58
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    ProjectileSkinMeta = t1
}
