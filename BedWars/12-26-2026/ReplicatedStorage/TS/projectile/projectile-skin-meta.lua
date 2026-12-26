-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local ProjectileSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-skin-type").ProjectileSkin
local t1 = {
    [ProjectileSkin.LASSO_GOLD_VICTORIOUS_COWGIRL] = {
        projectileType = "lasso",
        modelName = ProjectileSkin.LASSO_GOLD_VICTORIOUS_COWGIRL
    },
    [ProjectileSkin.LASSO_PLATINUM_VICTORIOUS_COWGIRL] = {
        projectileType = "lasso",
        modelName = ProjectileSkin.LASSO_PLATINUM_VICTORIOUS_COWGIRL
    },
    [ProjectileSkin.LASSO_DIAMOND_VICTORIOUS_COWGIRL] = {
        projectileType = "lasso",
        modelName = ProjectileSkin.LASSO_DIAMOND_VICTORIOUS_COWGIRL
    },
    [ProjectileSkin.LASSO_EMERALD_VICTORIOUS_COWGIRL] = {
        projectileType = "lasso",
        modelName = ProjectileSkin.LASSO_EMERALD_VICTORIOUS_COWGIRL
    },
    [ProjectileSkin.LASSO_NIGHTMARE_VICTORIOUS_COWGIRL] = {
        projectileType = "lasso",
        modelName = ProjectileSkin.LASSO_NIGHTMARE_VICTORIOUS_COWGIRL
    },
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
    },
    [ProjectileSkin.GHOST_VOID] = {
        projectileType = "ghost",
        modelName = "ghost_void"
    }
}
local FROSTED_SNOWBALL_CHROMA = ProjectileSkin.FROSTED_SNOWBALL_CHROMA
local t2 = {
    projectileType = "frosted_snowball",
    modelName = ProjectileSkin.FROSTED_SNOWBALL_CHROMA
}
local frosty = BedwarsKitSkinMeta[BedwarsKitSkin.FROSTY_CHROMA].frosty

t2.particlesThemeColor = if frosty ~= nil then frosty.particlesThemeColor else frosty
t1[FROSTED_SNOWBALL_CHROMA] = t2
t1[ProjectileSkin.BEEHIVE_GRENADE_FROST_MOTH] = {
    projectileType = "beehive_grenade",
    modelName = ProjectileSkin.BEEHIVE_GRENADE_FROST_MOTH
}
t1[ProjectileSkin.TELEPORT_HAT_FESTIVE] = {
    projectileType = "teleport_hat",
    modelName = ProjectileSkin.TELEPORT_HAT_FESTIVE
}
t1[ProjectileSkin.FIRE_MATCH_CHROMA] = {
    projectileType = "fire_match",
    modelName = ProjectileSkin.FIRE_MATCH_CHROMA
}
t1[ProjectileSkin.FIRE_MATCH_VOID] = {
    projectileType = "fire_match",
    modelName = ProjectileSkin.FIRE_MATCH_VOID
}

return {
    getProjectileSkinMeta = function(p1) -- getProjectileSkinMeta | line: 113
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    ProjectileSkinMeta = t1
}
