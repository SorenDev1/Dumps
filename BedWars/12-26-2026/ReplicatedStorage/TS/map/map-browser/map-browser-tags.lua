-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BEDWARS = "bedwars"
t1.bedwars = "BEDWARS"
self.PVP = "pvp"
t1.pvp = "PVP"
self.ROLEPLAY = "roleplay"
t1.roleplay = "ROLEPLAY"
self.BUILDING = "building"
t1.building = "BUILDING"
self.OBBY = "obby"
t1.obby = "OBBY"
self.MINIGAME = "minigame"
t1.minigame = "MINIGAME"

return {
    MapBrowserTags = self
}
