-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ImageId
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    BedwarsShopCategoryMeta = {
        [BedwarsShopCategory.Recommended] = {
            name = "⭐ Recommended",
            displayLayoutOrder = 0
        },
        [BedwarsShopCategory.Blocks] = {
            name = "Blocks",
            displayLayoutOrder = 1
        },
        [BedwarsShopCategory.Combat] = {
            name = "Combat",
            displayLayoutOrder = 2
        },
        [BedwarsShopCategory.Tools] = {
            name = "Tools",
            displayLayoutOrder = 3
        },
        [BedwarsShopCategory.Potions] = {
            name = "Potions",
            displayLayoutOrder = 4
        },
        [BedwarsShopCategory.Void] = {
            name = "Void",
            layoutOrder = 4,
            icon = BedwarsImageId.VOID_ICON_SOLID,
            unlockable = {
                disableTillUnlocked = true
            }
        },
        [BedwarsShopCategory.Armory] = {
            name = "Armory",
            layoutOrder = 1,
            disabled = true,
            icon = ImageId.HELMET_SOLID,
            unlockable = {
                teamUnlock = true,
                purchaseReq = {
                    price = 4,
                    currency = ItemType.DIAMOND
                }
            }
        },
        [BedwarsShopCategory.Pirate] = {
            name = "Become a Pirate",
            disabled = true,
            layoutOrder = 4,
            icon = BedwarsImageId.PIRATE_SKULL_ICON,
            unlockable = {
                teamUnlock = false,
                purchaseReq = {
                    price = 20,
                    currency = ItemType.IRON
                }
            }
        },
        [BedwarsShopCategory.Halloween] = {
            name = "Halloween",
            disabled = true,
            layoutOrder = 4,
            icon = images.events.halloween.halloween_icon
        },
        [BedwarsShopCategory.Seeds] = {
            name = "Seeds",
            layoutOrder = 2,
            icon = images.events.halloween.halloween_icon
        },
        [BedwarsShopCategory.Resources] = {
            name = "Resources",
            layoutOrder = 4
        },
        [BedwarsShopCategory.BlackMarket] = {
            name = "Black Market",
            layoutOrder = 5
        },
        [BedwarsShopCategory.Random] = {
            name = "Random (Changes each match)",
            displayLayoutOrder = 6
        }
    }
}
