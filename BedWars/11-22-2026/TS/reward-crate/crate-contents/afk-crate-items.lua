-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local CrateItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-items").CrateItemType

return {
    AFK_CRATE_ITEMS = {
        {
            amount = 1,
            itemType = CrateItemType.FLAT_BP_XP_1,
            rarity = CrateItemRarity.ONE_STAR
        },
        {
            amount = 1,
            itemType = CrateItemType.FLAT_BP_XP_2,
            rarity = CrateItemRarity.TWO_STAR
        },
        {
            amount = 1,
            itemType = CrateItemType.FLAT_BP_XP_3,
            rarity = CrateItemRarity.THREE_STAR
        },
        {
            amount = 1,
            itemType = CrateItemType.BATTLE_PASS_2X,
            rarity = CrateItemRarity.FOUR_STAR
        },
        {
            amount = 1,
            itemType = CrateItemType.LEVEL_UP_CRATE,
            rarity = CrateItemRarity.FOUR_STAR
        },
        {
            amount = 1,
            itemType = CrateItemType.DIAMOND_LUCKY_CRATE,
            rarity = CrateItemRarity.FIVE_STAR
        },
        {
            amount = 1,
            itemType = CrateItemType.RANDOM_KIT,
            rarity = CrateItemRarity.SIX_STAR
        }
    }
}
