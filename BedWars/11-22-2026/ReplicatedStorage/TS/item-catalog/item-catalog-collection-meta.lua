-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local ItemCatalogCollection = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item-catalog", "item-catalog-collection").ItemCatalogCollection

return {
    ItemCatalogMetaCollectionMeta = {
        [ItemCatalogCollection.DEFAULT] = {},
        [ItemCatalogCollection.HALLOWEEN_LUCKY_BLOCK] = {
            displayLabel = {
                name = "Halloween Collection",
                color = ColorUtil.hexColor(16738645)
            }
        },
        [ItemCatalogCollection.MYTHIC_WEAPON] = {
            displayLabel = {
                name = "Mythic Weapon Collection",
                color = ColorUtil.hexColor(16733658)
            }
        },
        [ItemCatalogCollection.MAGICAL_HERO_LUCKY_BLOCK] = {
            displayLabel = {
                name = "Magical Hero Collection",
                color = ColorUtil.hexColor(16423917)
            }
        }
    }
}
