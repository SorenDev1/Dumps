-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local DamageCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-categories").DamageCategory
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local t1 = {
    [DamageType.SNOWBALL] = {
        categories = { DamageCategory.PROJECTILE }
    },
    [DamageType.POISON] = {
        categories = {
            DamageCategory.NO_APPLY_ENCHANT,
            DamageCategory.REPEATING
        }
    },
    [DamageType.BURN] = {
        categories = {
            DamageCategory.NO_APPLY_ENCHANT,
            DamageCategory.REPEATING
        },
        killFeedIcon = BedwarsImageId.killfeed.fire
    },
    [DamageType.STATIC] = {
        categories = {
            DamageCategory.NO_APPLY_ENCHANT,
            DamageCategory.ELECTRIC_WITH_ZAPPED_3
        }
    },
    [DamageType.WIND] = {
        categories = { DamageCategory.NO_APPLY_ENCHANT }
    },
    [DamageType.BLEED] = {
        categories = {
            DamageCategory.NO_APPLY_ENCHANT,
            DamageCategory.REPEATING
        }
    },
    [DamageType.POGO_STICK] = {
        killFeedIcon = images.items.kill_feed_icon_2
    },
    [DamageType.VOID] = {
        killFeedIcon = BedwarsImageId.killfeed.fall_damage
    },
    [DamageType.FALL] = {
        killFeedIcon = BedwarsImageId.killfeed.fall_damage
    },
    [DamageType.PROJECTILE] = {
        categories = { DamageCategory.PROJECTILE },
        killFeedIcon = BedwarsImageId.killfeed.bow
    },
    [DamageType.SWORD] = {
        killFeedIcon = BedwarsImageId.killfeed.sword
    },
    [DamageType.TNT] = {
        killFeedIcon = BedwarsImageId.killfeed.bomb
    },
    [DamageType.MINIGAME_DAMAGE] = {
        killFeedIcon = BedwarsImageId.killfeed.storm
    },
    [DamageType.SNOWBOARDING_MINIGAME_AVALANCHE] = {
        name = "Avalanche",
        killFeedIcon = BedwarsImageId.killfeed.storm
    },
    [DamageType.VOID_TITANS_BLESSING] = {
        categories = {
            DamageCategory.TRUE_DAMAGE,
            DamageCategory.REPEATING
        }
    },
    [DamageType.TESLA_TRAP] = {
        categories = { DamageCategory.ELECTRIC_WITH_ZAPPED_3 },
        killFeedIcon = getItemMeta(ItemType.TESLA_TRAP).image
    },
    [DamageType.ZOMBIE_DISCHARGE_LIGHTNING] = {
        categories = { DamageCategory.ELECTRIC_WITH_ZAPPED_3 }
    },
    [DamageType.JELLYFISH_ZAP] = {
        killFeedIcon = images.kits.jellyfish.kill_feed_icon,
        categories = { DamageCategory.ELECTRIC_WITH_ZAPPED_3 }
    },
    [DamageType.GATHER_BOT_ZAP] = {
        categories = { DamageCategory.ELECTRIC_WITH_ZAPPED_3 }
    },
    [DamageType.WIZARD_LIGHTNING_STRIKE] = {
        categories = { DamageCategory.ELECTRIC_WITH_ZAPPED_3 }
    },
    [DamageType.SAND_TORNADO] = {
        killFeedIcon = BedwarsImageId.AIRBENDER_SANDSTORM_ABILITY_ICON
    },
    [DamageType.SOUL_LINK] = {
        killFeedIcon = BedwarsImageId.SOUL_LINK_KILL_FEED_ICON,
        categories = { DamageCategory.NO_APPLY_ENCHANT }
    },
    [DamageType.WATER] = {
        name = "Water",
        killFeedIcon = BedwarsImageId.SOAKED
    },
    [DamageType.RAVEN] = {
        name = "Raven",
        categories = {
            DamageCategory.NO_APPLY_ENCHANT,
            DamageCategory.REPEATING
        },
        killFeedIcon = images.kits.raven.raven_cluster_bomb_icon
    }
}

return {
    DamageTypeMeta = t1,
    getDamageTypeMeta = function(p1) -- line: 92
        -- upvalues: t1 (copy)
        return t1[p1]
    end
}
