-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local CrateItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-items").CrateItemType
local t1 = {
    {
        amount = 1,
        itemType = CrateItemType.YUZI_BRB,
        rarity = CrateItemRarity.ONE_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.HATS_OFF,
        rarity = CrateItemRarity.ONE_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.HMM_OK,
        rarity = CrateItemRarity.ONE_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.BEEKEEPER_GIFT,
        rarity = CrateItemRarity.ONE_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.KALIYAH_PUMPED,
        rarity = CrateItemRarity.ONE_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.ALCHEMIST_EVIL,
        rarity = CrateItemRarity.TWO_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.CONQUEROR_FIREBALL,
        rarity = CrateItemRarity.TWO_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.ALL_GOOD,
        rarity = CrateItemRarity.TWO_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.BOMB_EMOJI,
        rarity = CrateItemRarity.TWO_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.DESTROYER,
        rarity = CrateItemRarity.TWO_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.LEGEND,
        rarity = CrateItemRarity.FIVE_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.FLYING_BACKPACK,
        rarity = CrateItemRarity.THREE_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.MYTHIC_GAUNTLETS,
        rarity = CrateItemRarity.FOUR_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.DINO_MOUNT,
        rarity = CrateItemRarity.FIVE_STAR
    },
    {
        amount = 1,
        itemType = CrateItemType.KITSKIN_CRATE_FRAGMENT,
        rarity = getConsumableMeta(ConsumableType.KITSKIN_CRATE_FRAGMENT).rarity
    }
}
local v1 = #t1
local t2 = {
    ItemSkinType.BANANA_WOOD_SWORD,
    ItemSkinType.BANANA_STONE_SWORD,
    ItemSkinType.BANANA_IRON_SWORD,
    ItemSkinType.BANANA_DIAMOND_SWORD,
    ItemSkinType.BANANA_EMERALD_SWORD,
    ItemSkinType.BALLOON_WOOD_SWORD,
    ItemSkinType.BALLOON_STONE_SWORD,
    ItemSkinType.BALLOON_IRON_SWORD,
    ItemSkinType.BALLOON_DIAMOND_SWORD,
    ItemSkinType.BALLOON_EMERALD_SWORD,
    ItemSkinType.GINGERBREAD_WOOD_SWORD,
    ItemSkinType.GINGERBREAD_STONE_SWORD,
    ItemSkinType.GINGERBREAD_IRON_SWORD,
    ItemSkinType.GINGERBREAD_DIAMOND_SWORD,
    ItemSkinType.GINGERBREAD_EMERALD_SWORD,
    ItemSkinType.GINGERBREAD_WOOD_PICKAXE,
    ItemSkinType.GINGERBREAD_STONE_PICKAXE,
    ItemSkinType.GINGERBREAD_IRON_PICKAXE,
    ItemSkinType.GINGERBREAD_DIAMOND_PICKAXE
}

local function v2(p1) -- line: 72
    -- upvalues: getItemSkinMeta (copy)
    local rarity = getItemSkinMeta(p1).rarity

    return if rarity ~= nil then {
        amount = 1,
        itemType = p1,
        rarity = rarity
    } else nil
end

local t3 = {}
local n1 = 0

for v3, v4 in t2 do
    local _ = v3 - 1
    local rarity = getItemSkinMeta(v4).rarity
    local t4 = if rarity == nil then nil else {
        amount = 1,
        itemType = v4,
        rarity = rarity
    }

    if t4 ~= nil then
        n1 += 1
        t3[n1] = t4
    end
end

local v5 = #t3

table.move(t3, 1, v5, v1 + 1, t1)

local v6 = v1 + v5

t1[v6 + 1] = {
    amount = 1,
    itemType = CrateItemType.BED_COIN_100,
    rarity = CrateItemRarity.ONE_STAR
}
t1[v6 + 2] = {
    amount = 1,
    itemType = CrateItemType.BED_COIN_200,
    rarity = CrateItemRarity.TWO_STAR
}
t1[v6 + 3] = {
    amount = 1,
    itemType = CrateItemType.BED_COIN_350,
    rarity = CrateItemRarity.THREE_STAR
}
t1[v6 + 4] = {
    amount = 1,
    itemType = CrateItemType.BED_COIN_600,
    rarity = CrateItemRarity.FOUR_STAR
}
t1[v6 + 5] = {
    amount = 1,
    itemType = CrateItemType.KIT_RENTAL_BATTLEPASS_7,
    rarity = getConsumableMeta(ConsumableType.KIT_RENTAL_BATTLEPASS_7).rarity
}
t1[v6 + 6] = {
    amount = 1,
    itemType = CrateItemType.KIT_RENTAL_ALL_7,
    rarity = getConsumableMeta(ConsumableType.KIT_RENTAL_ALL_7).rarity
}
t1[v6 + 7] = {
    amount = 1,
    itemType = CrateItemType.ARMOR_TRIM_1_5X,
    rarity = getConsumableMeta(ConsumableType.ARMOR_TRIM_1_5X).rarity
}
t1[v6 + 8] = {
    amount = 1,
    itemType = CrateItemType.ARMOR_TRIM_2X,
    rarity = getConsumableMeta(ConsumableType.ARMOR_TRIM_2X).rarity
}
t1[v6 + 9] = {
    amount = 1,
    itemType = CrateItemType.ARMOR_TRIM_3X,
    rarity = getConsumableMeta(ConsumableType.ARMOR_TRIM_3X).rarity
}
t1[v6 + 10] = {
    amount = 1,
    itemType = CrateItemType.RANDOM_KIT,
    rarity = CrateItemRarity.SIX_STAR
}
t1[v6 + 11] = {
    amount = 1,
    itemType = CrateItemType.FIRE_BLACK,
    rarity = CrateItemRarity.FIVE_STAR
}
t1[v6 + 12] = {
    amount = 1,
    itemType = CrateItemType.FIRE_PURPLE,
    rarity = CrateItemRarity.FIVE_STAR
}
t1[v6 + 13] = {
    amount = 1,
    itemType = CrateItemType.FIRE_RED,
    rarity = CrateItemRarity.FIVE_STAR
}
t1[v6 + 14] = {
    amount = 1,
    itemType = CrateItemType.ANNIVERSARY,
    rarity = CrateItemRarity.FIVE_STAR
}

return {
    LUCKY_CRATE_ITEMS = t1
}
