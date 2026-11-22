-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local PvPArenaAugmentClass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-class").PvPArenaAugmentClass
local t1 = {
    [PvPArenaAugmentClass.STAT] = {
        image = BedwarsImageId.PVP_ARENA_STAT_AUGMENT_ICON
    },
    [PvPArenaAugmentClass.ABILITY] = {
        image = BedwarsImageId.PVP_ARENA_ABILITY_AUGMENT_ICON
    },
    [PvPArenaAugmentClass.ENCHANT] = {
        image = BedwarsImageId.PVP_ARENA_ENCHANT_AUGMENT_ICON
    },
    [PvPArenaAugmentClass.ITEM] = {
        image = BedwarsImageId.PVP_ARENA_ITEM_AUGMENT_ICON
    },
    [PvPArenaAugmentClass.PASSIVE] = {
        image = BedwarsImageId.PVP_ARENA_PASSIVE_AUGMENT_ICON
    }
}

return {
    getPvpArenaAugmentClassMeta = function(p1) -- getPvpArenaAugmentClassMeta | line: 22
        -- upvalues: t1 (copy)
        return t1[p1]
    end
}
