-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NONE = "none"
t1.none = "NONE"
self.INTERMISSON = "intermission"
t1.intermission = "INTERMISSON"
self.INTERMISSION_AUGMENT_SELECTION = "intermission_augment_selection"
t1.intermission_augment_selection = "INTERMISSION_AUGMENT_SELECTION"
self.MATCH = "match"
t1.match = "MATCH"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.PRE = "pre"
t4.pre = "PRE"
self2.INTERMISSION = "intermission"
t4.intermission = "INTERMISSION"
self2.IN_PROGRESS = "in_progress"
t4.in_progress = "IN_PROGRESS"
self2.POST = "post"
t4.post = "POST"

return {
    PvPArenaStageType = self,
    PvPArenaGameState = self2
}
