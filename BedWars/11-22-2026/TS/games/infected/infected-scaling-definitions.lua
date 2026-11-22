-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local InfectedVariantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "infected", "infected-variant-type").InfectedVariantType

return {
    INFECTED_SCALING_DEFINITION = {
        [InfectedVariantType.TANK] = {
            scalingTiers = {
                {
                    minPointsRequired = 0,
                    maxHealthScaling = 0,
                    weaponScaling = ItemType.WOOD_SWORD,
                    progressBarIcon = getItemMeta(ItemType.WOOD_SWORD).image
                },
                {
                    minPointsRequired = 200,
                    maxHealthScaling = 25,
                    weaponScaling = ItemType.STONE_SWORD,
                    additionalItems = { ItemType.IRON_PICKAXE },
                    progressBarIcon = getItemMeta(ItemType.STONE_SWORD).image
                },
                {
                    minPointsRequired = 450,
                    maxHealthScaling = 100,
                    sledgehammerDamage = 20,
                    weaponScaling = ItemType.STONE_SWORD,
                    additionalItems = { ItemType.NOXIOUS_SLEDGEHAMMER },
                    progressBarIcon = getItemMeta(ItemType.NOXIOUS_SLEDGEHAMMER).image
                },
                {
                    minPointsRequired = 800,
                    maxHealthScaling = 150,
                    sledgehammerDamage = 30,
                    weaponScaling = ItemType.IRON_SWORD,
                    additionalItems = { ItemType.DIAMOND_PICKAXE },
                    progressBarIcon = getItemMeta(ItemType.IRON_SWORD).image
                },
                {
                    minPointsRequired = 1200,
                    maxHealthScaling = 250,
                    sledgehammerDamage = 50,
                    weaponScaling = ItemType.IRON_SWORD,
                    progressBarIcon = BedwarsImageId.INFECTED_HEALTH
                },
                {
                    minPointsRequired = 1800,
                    maxHealthScaling = 400,
                    sledgehammerDamage = 80,
                    weaponScaling = ItemType.DIAMOND_SWORD,
                    progressBarIcon = getItemMeta(ItemType.DIAMOND_SWORD).image
                }
            },
            defaultScalingWeapon = ItemType.WOOD_SWORD
        },
        [InfectedVariantType.DISRUPTOR] = {
            scalingTiers = {
                {
                    minPointsRequired = 0,
                    maxHealthScaling = 0,
                    weaponScaling = ItemType.WOOD_SWORD,
                    progressBarIcon = getItemMeta(ItemType.WOOD_SWORD).image
                },
                {
                    minPointsRequired = 200,
                    maxHealthScaling = 25,
                    weaponScaling = ItemType.STONE_SWORD,
                    additionalItems = { ItemType.IRON_PICKAXE },
                    progressBarIcon = getItemMeta(ItemType.STONE_SWORD).image
                },
                {
                    minPointsRequired = 550,
                    maxHealthScaling = 50,
                    weaponScaling = ItemType.IRON_SWORD,
                    progressBarIcon = getItemMeta(ItemType.IRON_SWORD).image
                },
                {
                    minPointsRequired = 1100,
                    maxHealthScaling = 100,
                    weaponScaling = ItemType.DIAMOND_SWORD,
                    additionalItems = { ItemType.DIAMOND_PICKAXE },
                    progressBarIcon = getItemMeta(ItemType.DIAMOND_SWORD).image
                },
                {
                    minPointsRequired = 1800,
                    maxHealthScaling = 200,
                    weaponScaling = ItemType.DIAMOND_SWORD,
                    progressBarIcon = BedwarsImageId.INFECTED_HEALTH
                }
            },
            defaultScalingWeapon = ItemType.WOOD_SWORD
        },
        [InfectedVariantType.RUSH] = {
            scalingTiers = {
                {
                    minPointsRequired = 0,
                    maxHealthScaling = 0,
                    weaponScaling = ItemType.WOOD_DAGGER,
                    progressBarIcon = BedwarsImageId.WOOD_DAGGER
                },
                {
                    minPointsRequired = 200,
                    maxHealthScaling = 0,
                    weaponScaling = ItemType.STONE_DAGGER,
                    progressBarIcon = BedwarsImageId.STONE_DAGGER
                },
                {
                    minPointsRequired = 500,
                    maxHealthScaling = 25,
                    weaponScaling = ItemType.IRON_DAGGER,
                    progressBarIcon = BedwarsImageId.IRON_DAGGER
                },
                {
                    minPointsRequired = 850,
                    maxHealthScaling = 75,
                    weaponScaling = ItemType.IRON_DAGGER,
                    additionalItems = { ItemType.IRON_PICKAXE },
                    progressBarIcon = BedwarsImageId.INFECTED_HEALTH
                },
                {
                    minPointsRequired = 1300,
                    maxHealthScaling = 125,
                    weaponScaling = ItemType.DIAMOND_DAGGER,
                    progressBarIcon = BedwarsImageId.DIAMOND_DAGGER
                },
                {
                    minPointsRequired = 1900,
                    maxHealthScaling = 175,
                    weaponScaling = ItemType.MYTHIC_DAGGER,
                    additionalItems = { ItemType.DIAMOND_PICKAXE },
                    progressBarIcon = BedwarsImageId.MYTHIC_DAGGER
                }
            },
            defaultScalingWeapon = ItemType.WOOD_DAGGER
        },
        [InfectedVariantType.PROWLER] = {
            scalingTiers = {
                {
                    minPointsRequired = 0,
                    maxHealthScaling = 0,
                    weaponScaling = ItemType.WOOD_SWORD,
                    progressBarIcon = getItemMeta(ItemType.WOOD_SWORD).image
                },
                {
                    minPointsRequired = 200,
                    maxHealthScaling = 25,
                    weaponScaling = ItemType.STONE_SWORD,
                    progressBarIcon = getItemMeta(ItemType.STONE_SWORD).image
                },
                {
                    minPointsRequired = 550,
                    maxHealthScaling = 50,
                    weaponScaling = ItemType.IRON_SWORD,
                    additionalItems = { ItemType.IRON_PICKAXE },
                    progressBarIcon = getItemMeta(ItemType.IRON_SWORD).image
                },
                {
                    minPointsRequired = 1100,
                    maxHealthScaling = 100,
                    weaponScaling = ItemType.DIAMOND_SWORD,
                    progressBarIcon = getItemMeta(ItemType.DIAMOND_SWORD).image
                },
                {
                    minPointsRequired = 1800,
                    maxHealthScaling = 200,
                    weaponScaling = ItemType.DIAMOND_SWORD,
                    additionalItems = { ItemType.DIAMOND_PICKAXE },
                    progressBarIcon = BedwarsImageId.INFECTED_HEALTH
                }
            },
            defaultScalingWeapon = ItemType.WOOD_SWORD
        }
    }
}
