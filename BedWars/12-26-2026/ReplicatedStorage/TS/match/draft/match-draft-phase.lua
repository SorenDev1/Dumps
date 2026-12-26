-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LOADING = 0
t1[0] = "LOADING"
self.BANNING = 1
t1[1] = "BANNING"
self.BANNING_TRANSITION = 2
t1[2] = "BANNING_TRANSITION"
self.KIT_SELECT = 3
t1[3] = "KIT_SELECT"
self.KIT_SELECT_POST = 4
t1[4] = "KIT_SELECT_POST"
self.START_MATCH = 5
t1[5] = "START_MATCH"

return {
    MatchDraftPhase = self
}
