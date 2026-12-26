-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.COLLECTION = "Collection"
t1.Collection = "COLLECTION"
self.EMOTES = "Emotes"
t1.Emotes = "EMOTES"
self.KILL_EFFECTS = "Kill Effects"
t1["Kill Effects"] = "KILL_EFFECTS"
self.WIN_EFFECTS = "Win Effects"
t1["Win Effects"] = "WIN_EFFECTS"
self.TITLES = "Titles"
t1.Titles = "TITLES"
self.LOBBY_GADGETS = "Lobby Gadgets"
t1["Lobby Gadgets"] = "LOBBY_GADGETS"
self.PETS = "Pets"
t1.Pets = "PETS"
self.BREAK_BED_EFFECTS = "Break Bed Effects"
t1["Break Bed Effects"] = "BREAK_BED_EFFECTS"
self.BADGES = "Achievements"
t1.Achievements = "BADGES"
self.BED_SKIN = "Bed Skin"
t1["Bed Skin"] = "BED_SKIN"
self.CONSUMABLES = "Consumables"
t1.Consumables = "CONSUMABLES"

return {
    LockerTab = self,
    LockerTabMeta = {
        [self.COLLECTION] = {
            title = "⭐ Collection"
        }
    },
    LockerTabOrder = {
        [self.COLLECTION] = 0,
        [self.CONSUMABLES] = 1,
        [self.TITLES] = 2,
        [self.EMOTES] = 3,
        [self.LOBBY_GADGETS] = 4,
        [self.PETS] = 5,
        [self.KILL_EFFECTS] = 6,
        [self.WIN_EFFECTS] = 7,
        [self.BREAK_BED_EFFECTS] = 8,
        [self.BED_SKIN] = 9,
        [self.BADGES] = 10
    }
}
