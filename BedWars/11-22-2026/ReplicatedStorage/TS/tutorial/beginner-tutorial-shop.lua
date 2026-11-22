-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    ItemType.WOOL_WHITE,
    ItemType.LEATHER_CHESTPLATE,
    ItemType.STONE_SWORD
}
local t2 = {
    [ItemType.WOOL_WHITE] = "BeginnerTutorialPurchasedWool",
    [ItemType.LEATHER_CHESTPLATE] = "BeginnerTutorialPurchasedArmor",
    [ItemType.STONE_SWORD] = "BeginnerTutorialPurchasedSword"
}

return {
    BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE = "BeginnerTutorialShopTargetItem",
    getBeginnerTutorialPurchasedAttribute = function(p1) -- getBeginnerTutorialPurchasedAttribute | line: 11
        -- upvalues: t2 (copy)
        return t2[p1]
    end,
    isBeginnerTutorialShopItem = function(p2) -- isBeginnerTutorialShopItem | line: 15
        -- upvalues: t1 (copy)
        return table.find(t1, p2) ~= nil
    end,
    BEGINNER_TUTORIAL_SHOP_ITEMS = t1
}
