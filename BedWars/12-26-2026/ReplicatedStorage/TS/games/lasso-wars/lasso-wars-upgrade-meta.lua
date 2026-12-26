-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "lasso-wars", "lasso-wars-types")
local LassoCategory, LassoUpgradeType = v1.LassoCategory, v1.LassoUpgradeType

return {
    LassoWarsUpgrades = {
        [LassoUpgradeType.SPEED] = {
            displayName = "Speed",
            layoutOrder = 1,
            description = "Increases the throw speed of your lasso.",
            category = LassoCategory.OFFENSIVE,
            icon = BedwarsImageId.LASSO_SPEED_BUFF,
            upgrades = {
                {
                    level = 0,
                    price = 0,
                    upgrade = "200"
                },
                {
                    level = 1,
                    price = 1,
                    upgrade = "200 → 250"
                },
                {
                    level = 2,
                    price = 1,
                    upgrade = "250 → 300"
                },
                {
                    level = 3,
                    price = 2,
                    upgrade = "300 → 350"
                },
                {
                    level = 4,
                    price = 2,
                    upgrade = "350 → 400"
                }
            }
        },
        [LassoUpgradeType.RANGE] = {
            displayName = "Range",
            layoutOrder = 2,
            description = "Increases the range of your lasso.",
            category = LassoCategory.OFFENSIVE,
            icon = BedwarsImageId.LASSO_RANGE_BUFF,
            upgrades = {
                {
                    level = 0,
                    price = 0,
                    upgrade = "65"
                },
                {
                    level = 1,
                    price = 1,
                    upgrade = "65 → 80"
                },
                {
                    level = 2,
                    price = 2,
                    upgrade = "80 → 95"
                },
                {
                    level = 3,
                    price = 3,
                    upgrade = "95 → 110"
                },
                {
                    level = 4,
                    price = 4,
                    upgrade = "110 → 125"
                }
            }
        },
        [LassoUpgradeType.COOLDOWN] = {
            displayName = "Cooldown",
            layoutOrder = 3,
            description = "Decreases the cooldown of your lasso.",
            category = LassoCategory.OFFENSIVE,
            icon = BedwarsImageId.LASSO_COOLDOWN_BUFF,
            upgrades = {
                {
                    level = 0,
                    price = 0,
                    upgrade = "7"
                },
                {
                    level = 1,
                    price = 2,
                    upgrade = "6 → 4"
                },
                {
                    level = 2,
                    price = 2,
                    upgrade = "4 → 2"
                },
                {
                    level = 3,
                    price = 3,
                    upgrade = "4 → 2"
                }
            }
        },
        [LassoUpgradeType.DAMAGE] = {
            displayName = "Lasso Damage",
            layoutOrder = 4,
            description = "Deals damage when you grab an enemy with your lasso.",
            category = LassoCategory.OFFENSIVE,
            icon = BedwarsImageId.LASSO_DAMAGE,
            upgrades = {
                {
                    level = 0,
                    price = 0,
                    upgrade = "5"
                },
                {
                    level = 1,
                    price = 1,
                    upgrade = "5 → 10"
                },
                {
                    level = 2,
                    price = 2,
                    upgrade = "10 → 20"
                },
                {
                    level = 3,
                    price = 3,
                    upgrade = "20 → 30"
                }
            }
        },
        [LassoUpgradeType.LASSO_ARMOR] = {
            displayName = "Lasso Armor",
            layoutOrder = 5,
            description = "Nullifies one lasso hit against you. Breaks on activation.",
            category = LassoCategory.DEFENSIVE,
            icon = BedwarsImageId.LASSO_GUARD,
            upgrades = {
                {
                    level = 0,
                    price = 0,
                    upgrade = ""
                },
                {
                    level = 1,
                    price = 1,
                    upgrade = "One time use"
                }
            }
        },
        [LassoUpgradeType.HEAVY] = {
            displayName = "Heavy",
            layoutOrder = 6,
            description = "When lassoed by an enemy you get pulled slower.",
            category = LassoCategory.DEFENSIVE,
            icon = BedwarsImageId.LASSO_HEAVY,
            upgrades = {
                {
                    level = 0,
                    price = 0,
                    upgrade = "Not Heavy"
                },
                {
                    level = 1,
                    price = 1,
                    upgrade = "Not Heavy → Heavy"
                },
                {
                    level = 2,
                    price = 2,
                    upgrade = "Heavy → Heaviest"
                }
            }
        }
    }
}
