-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    ItemType.WOOD_SWORD,
    ItemType.STONE_SWORD,
    ItemType.IRON_SWORD,
    ItemType.DIAMOND_SWORD,
    ItemType.EMERALD_SWORD,
    ItemType.WOOD_PICKAXE,
    ItemType.STONE_PICKAXE,
    ItemType.IRON_PICKAXE,
    ItemType.DIAMOND_PICKAXE,
    ItemType.WOOD_AXE,
    ItemType.STONE_AXE,
    ItemType.IRON_AXE,
    ItemType.DIAMOND_AXE,
    ItemType.WOOD_BOW,
    ItemType.WOOD_CROSSBOW,
    ItemType.HEADHUNTER
}
local t2 = {}

for _, v1 in t1 do
    t2[v1] = true
end

local t3 = {
    [ItemType.WOOD_BOW] = {
        ItemType.FEATHER_BOW,
        ItemType.FALCONER_BOW,
        ItemType.FLOWER_BOW,
        ItemType.LIFE_BOW
    },
    [ItemType.WOOD_CROSSBOW] = {
        ItemType.OG_WOOD_CROSSBOW,
        ItemType.TACTICAL_CROSSBOW,
        ItemType.FLOWER_CROSSBOW,
        ItemType.FALCONER_CROSSBOW,
        ItemType.LIFE_CROSSBOW
    },
    [ItemType.HEADHUNTER] = {
        ItemType.TACTICAL_HEADHUNTER,
        ItemType.FLOWER_HEADHUNTER,
        ItemType.FALCONER_HEADHUNTER,
        ItemType.LIFE_HEADHUNTER
    }
}

local function isBaseSkinnableItem(p1) -- line: 22
    -- upvalues: t2 (copy)
    return t2[p1] ~= nil
end

local function getItemSkinCatalogItemTypes(p2) -- line: 26
    -- upvalues: t3 (copy)
    local t4 = {
        p2
    }
    local v2 = #t4
    local v3 = t3[p2]

    if v3 == nil then
        v3 = {}
    end

    table.move(v3, 1, #v3, v2 + 1, t4)

    return t4
end

return {
    isBaseSkinnableItem = isBaseSkinnableItem,
    getItemSkinCatalogItemTypes = getItemSkinCatalogItemTypes,
    itemSkinBelongsToCatalog = function(p3, p4) -- itemSkinBelongsToCatalog | line: 37
        -- upvalues: getItemSkinCatalogItemTypes (copy)
        local v4 = getItemSkinCatalogItemTypes(p3)

        return table.find(v4, p4) ~= nil
    end,
    SKINNABLE_BASE_ITEMS = t1
}
