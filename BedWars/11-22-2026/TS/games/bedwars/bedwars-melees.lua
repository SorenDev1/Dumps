-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    ItemType.WIZARD_STICK,
    ItemType.WOOD_SWORD,
    ItemType.WOOD_DAO,
    ItemType.WOOD_GUN_BLADE,
    ItemType.WOOD_SCYTHE,
    ItemType.WOOD_GREAT_HAMMER,
    ItemType.STONE_SWORD,
    ItemType.STONE_DAO,
    ItemType.STONE_GUN_BLADE,
    ItemType.STONE_SCYTHE,
    ItemType.STONE_GREAT_HAMMER,
    ItemType.IRON_SWORD,
    ItemType.IRON_DAO,
    ItemType.IRON_GUN_BLADE,
    ItemType.IRON_SCYTHE,
    ItemType.IRON_GREAT_HAMMER,
    ItemType.DIAMOND_SWORD,
    ItemType.DIAMOND_DAO,
    ItemType.DIAMOND_GUN_BLADE,
    ItemType.DIAMOND_SCYTHE,
    ItemType.DIAMOND_GREAT_HAMMER,
    ItemType.HEAVENLY_SWORD,
    ItemType.INFERNAL_SABER,
    ItemType.ICE_SWORD,
    ItemType.VOID_SWORD,
    ItemType.GLITCH_WOOD_SWORD,
    ItemType.LASER_SWORD,
    ItemType.EMERALD_SWORD,
    ItemType.EMERALD_DAO,
    ItemType.EMERALD_GUN_BLADE,
    ItemType.MYTHIC_SCYTHE,
    ItemType.MYTHIC_GREAT_HAMMER,
    ItemType.RAGEBLADE
}
local t2 = {
    ItemType.WOOD_GREAT_HAMMER,
    ItemType.STONE_GREAT_HAMMER,
    ItemType.IRON_GREAT_HAMMER,
    ItemType.DIAMOND_GREAT_HAMMER,
    ItemType.FISHERMAN_GREAT_HAMMER,
    ItemType.MYTHIC_GREAT_HAMMER
}
local t3 = {
    ItemType.WOOD_DAGGER,
    ItemType.STONE_DAGGER,
    ItemType.IRON_DAGGER,
    ItemType.DIAMOND_DAGGER,
    ItemType.FISHERMAN_DAGGER,
    ItemType.MYTHIC_DAGGER
}
local t4 = {
    ItemType.WOOD_SWORD,
    ItemType.STONE_SWORD,
    ItemType.IRON_SWORD,
    ItemType.DIAMOND_SWORD,
    ItemType.EMERALD_SWORD
}
local t5 = {
    ItemType.WOOD_GAUNTLETS,
    ItemType.STONE_GAUNTLETS,
    ItemType.IRON_GAUNTLETS,
    ItemType.DIAMOND_GAUNTLETS,
    ItemType.FISHERMAN_WARFIST,
    ItemType.MYTHIC_GAUNTLETS_PLAIN,
    ItemType.MYTHIC_GAUNTLETS
}
local t6 = {
    ItemType.WOOD_SCYTHE,
    ItemType.STONE_SCYTHE,
    ItemType.IRON_SCYTHE,
    ItemType.DIAMOND_SCYTHE,
    ItemType.FISHERMAN_SCYTHE,
    ItemType.MYTHIC_SCYTHE
}
local t7 = {
    ItemType.WOOD_SWORD,
    ItemType.WOOD_DAGGER,
    ItemType.WOOD_SCYTHE,
    ItemType.WOOD_GREAT_HAMMER,
    ItemType.WOOD_GAUNTLETS,
    ItemType.WOOD_DAO,
    ItemType.WOOD_GUN_BLADE
}
local t8 = {
    ItemType.WOOD_DAO,
    ItemType.STONE_DAO,
    ItemType.IRON_DAO,
    ItemType.DIAMOND_DAO,
    ItemType.EMERALD_DAO
}
local t9 = {
    ItemType.WOOD_GUN_BLADE,
    ItemType.STONE_GUN_BLADE,
    ItemType.IRON_GUN_BLADE,
    ItemType.DIAMOND_GUN_BLADE,
    ItemType.EMERALD_GUN_BLADE
}

return {
    BedwarsMelees = t1,
    BedWarsGreatHammers = t2,
    BedWarsDaggers = t3,
    BedWarsSwords = t4,
    BedWarsGauntlets = t5,
    BedWarsScythes = t6,
    BaseMelee = t7,
    Daos = t8,
    GunBlade = t9,
    IceQueenCustomUpgradePath = {
        ItemType.WOOD_SWORD,
        ItemType.STONE_SWORD,
        ItemType.IRON_SWORD,
        ItemType.ICE_SWORD
    },
    LumenCustomUpgradePath = {
        ItemType.WOOD_SWORD,
        ItemType.STONE_SWORD,
        ItemType.IRON_SWORD,
        ItemType.HEAVENLY_SWORD
    },
    EmberCustomUpgradePath = {
        ItemType.WOOD_SWORD,
        ItemType.STONE_SWORD,
        ItemType.IRON_SWORD,
        ItemType.INFERNAL_SABER
    },
    getUpgradePathFromMelee = function(p1) -- line: 17
        -- upvalues: t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t8 (copy), t9 (copy)
        for _, v1 in { t4, t8, t9, t6, t2, t3, t5 } do
            if table.find(v1, p1) ~= nil then
                return v1
            end
        end

        return {}
    end,
    getPlayerBestBaseSword = function(p2) -- line: 27
        -- upvalues: InventoryUtil (copy), t4 (copy)
        local items = InventoryUtil.getInventory(p2).items

        local function v2(p3) -- line: 29
            -- upvalues: t4 (copy)
            local itemType = p3.itemType

            return table.find(t4, itemType) ~= nil
        end

        local t13 = {}
        local n1 = 0

        for v3, v4 in items do
            local _ = v3 - 1
            local itemType = v4.itemType

            if table.find(t4, itemType) ~= nil == true then
                n1 += 1
                t13[n1] = v4
            end
        end

        local function v5(p4, p5) -- line: 43
            -- upvalues: t4 (copy)
            local itemType = p4.itemType
            local v6 = (table.find(t4, itemType) or 0) - 1
            local itemType2 = p5.itemType

            return (table.find(t4, itemType2) or 0) - 1 < v6
        end

        table.sort(t13, v5)

        if #t13 == 0 then
            return nil
        end

        local v7 = t13[1]

        if v7 ~= nil then
            v7 = v7.itemType
        end

        return v7
    end
}
