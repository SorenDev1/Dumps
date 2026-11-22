-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local LockerItemCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-item-types").LockerItemCategory
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SWORDS = "swords"
t1.swords = "SWORDS"
self.PICK_AXES = "pick_axes"
t1.pick_axes = "PICK_AXES"
self.AXES = "axes"
t1.axes = "AXES"
self.RANGED = "ranged"
t1.ranged = "RANGED"
self.BED = "bed"
t1.bed = "BED"
self.WIN_EFFECT = "win_effect"
t1.win_effect = "WIN_EFFECT"
self.BED_BREAK_EFFECT = "bed_break_effect"
t1.bed_break_effect = "BED_BREAK_EFFECT"
self.KILL_EFFECT = "kill_effect"
t1.kill_effect = "KILL_EFFECT"
self.LOBBY_GADGET = "lobby_gadget"
t1.lobby_gadget = "LOBBY_GADGET"
self.PET = "pet"
t1.pet = "PET"
self.TITLES = "titles"
t1.titles = "TITLES"
self.ACHIEVEMENT = "achievement"
t1.achievement = "ACHIEVEMENT"

return {
    CollectionSection = self,
    CollectionSectionMeta = {
        [self.SWORDS] = {
            title = "Swords",
            layoutOrder = 2,
            skinBaseItemTypes = {
                ItemType.WOOD_SWORD,
                ItemType.STONE_SWORD,
                ItemType.IRON_SWORD,
                ItemType.DIAMOND_SWORD,
                ItemType.EMERALD_SWORD
            }
        },
        [self.PICK_AXES] = {
            title = "Pick Axes",
            layoutOrder = 4,
            skinBaseItemTypes = {
                ItemType.WOOD_PICKAXE,
                ItemType.STONE_PICKAXE,
                ItemType.IRON_PICKAXE,
                ItemType.DIAMOND_PICKAXE
            }
        },
        [self.AXES] = {
            title = "Axes",
            layoutOrder = 3,
            skinBaseItemTypes = {
                ItemType.WOOD_AXE,
                ItemType.STONE_AXE,
                ItemType.IRON_AXE,
                ItemType.DIAMOND_AXE
            }
        },
        [self.RANGED] = {
            title = "Ranged",
            layoutOrder = 1,
            skinBaseItemTypes = {
                ItemType.WOOD_BOW,
                ItemType.WOOD_CROSSBOW,
                ItemType.HEADHUNTER
            }
        },
        [self.BED] = {
            title = "Bed",
            layoutOrder = 1,
            lockerCategory = LockerItemCategory.BED_SKIN
        },
        [self.WIN_EFFECT] = {
            title = "Win Effect",
            layoutOrder = 2,
            lockerCategory = LockerItemCategory.WIN_EFFECT
        },
        [self.BED_BREAK_EFFECT] = {
            title = "Bed Break Effect",
            layoutOrder = 3,
            lockerCategory = LockerItemCategory.BED_BREAK_EFFECT
        },
        [self.KILL_EFFECT] = {
            title = "Kill Effect",
            layoutOrder = 4,
            lockerCategory = LockerItemCategory.KILL_EFFECT
        },
        [self.LOBBY_GADGET] = {
            title = "Lobby Gadget",
            layoutOrder = 5,
            lockerCategory = LockerItemCategory.LOBBY_GADGET
        },
        [self.PET] = {
            title = "Pet",
            layoutOrder = 6,
            lockerCategory = LockerItemCategory.PET
        },
        [self.TITLES] = {
            title = "Titles",
            layoutOrder = 7,
            lockerCategory = LockerItemCategory.TITLE
        },
        [self.ACHIEVEMENT] = {
            title = "Achievement",
            layoutOrder = 8,
            lockerCategory = LockerItemCategory.BADGE
        }
    }
}
