-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local TaliyahUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "taliyah", "taliyah-util").TaliyahUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    {
        disableTeammatePickup = true,
        itemType = ItemType.PUMPKIN,
        stages = {
            {
                time = 15
            },
            {
                time = 15
            },
            {
                time = 15
            }
        },
        requireKit = BedwarsKit.FARMER_CLETUS
    },
    {
        replant = true,
        disableTeammatePickup = true,
        itemType = ItemType.CARROT,
        stages = {
            {
                time = 35
            },
            {
                time = 40
            },
            {
                time = 45
            }
        },
        harvestReward = {
            amount = 1,
            itemType = ItemType.DIAMOND
        },
        requireKit = BedwarsKit.FARMER_CLETUS
    },
    {
        replant = true,
        disableTeammatePickup = true,
        itemType = ItemType.MELON,
        stages = {
            {
                time = 40
            },
            {
                time = 50
            },
            {
                time = 50
            }
        },
        harvestReward = {
            amount = 1.1,
            itemType = ItemType.EMERALD
        },
        requireKit = BedwarsKit.FARMER_CLETUS
    },
    {
        disableTeammatePickup = true,
        itemType = ItemType.CHICKEN_EGG_BLOCK,
        stages = {
            {
                time = TaliyahUtil.EGG_HARVEST_TIME / 4
            },
            {
                time = TaliyahUtil.EGG_HARVEST_TIME / 4
            },
            {
                time = TaliyahUtil.EGG_HARVEST_TIME / 4
            },
            {
                time = TaliyahUtil.EGG_HARVEST_TIME / 4
            }
        },
        harvestReward = {
            amount = 1,
            itemType = ItemType.CHICKEN_DEPLOY
        },
        requireKit = BedwarsKit.TALIYAH
    }
}

return {
    getCropConfig = function(p1) -- getCropConfig | line: 67
        -- upvalues: t1 (copy)
        for v1, v2 in t1 do
            local _ = v1 - 1

            if v2.itemType == p1 == true then
                return v2
            end
        end

        return nil
    end
}
