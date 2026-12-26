-- https://lua.expert

local LockerTab = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab").LockerTab
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.EMOTE = "EmoteType"
t1.EmoteType = "EMOTE"
self.TITLE = "TitleType"
t1.TitleType = "TITLE"
self.LOBBY_GADGET = "LobbyGadget"
t1.LobbyGadget = "LOBBY_GADGET"
self.PET = "Pet"
t1.Pet = "PET"
self.WIN_EFFECT = "WinEffect"
t1.WinEffect = "WIN_EFFECT"
self.BED_BREAK_EFFECT = "BedBreakEffect"
t1.BedBreakEffect = "BED_BREAK_EFFECT"
self.KILL_EFFECT = "KillEffect"
t1.KillEffect = "KILL_EFFECT"
self.BADGE = "Badges"
t1.Badges = "BADGE"
self.BED_SKIN = "BedSkin"
t1.BedSkin = "BED_SKIN"
self.ITEM_SKIN = "ItemSkin"
t1.ItemSkin = "ITEM_SKIN"

return {
    LockerItemCategory = self,
    LockerCategoryToTab = {
        [self.EMOTE] = LockerTab.EMOTES,
        [self.TITLE] = LockerTab.TITLES,
        [self.LOBBY_GADGET] = LockerTab.LOBBY_GADGETS,
        [self.PET] = LockerTab.PETS,
        [self.WIN_EFFECT] = LockerTab.WIN_EFFECTS,
        [self.BED_BREAK_EFFECT] = LockerTab.BREAK_BED_EFFECTS,
        [self.KILL_EFFECT] = LockerTab.KILL_EFFECTS,
        [self.BADGE] = LockerTab.BADGES,
        [self.BED_SKIN] = LockerTab.BED_SKIN,
        [self.ITEM_SKIN] = LockerTab.COLLECTION
    }
}
