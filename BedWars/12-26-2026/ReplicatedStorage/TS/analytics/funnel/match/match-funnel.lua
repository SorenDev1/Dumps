-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.JOINED_MATCH = "JOINED_MATCH"
t1.JOINED_MATCH = "JOINED_MATCH"
self.MATCH_COMPLETED = "MATCH_COMPLETED"
t1.MATCH_COMPLETED = "MATCH_COMPLETED"
self.PLAYED_AGAIN = "PLAYED_AGAIN"
t1.PLAYED_AGAIN = "PLAYED_AGAIN"

return {
    MATCH_FUNNEL_NAME = "Match Funnel",
    MatchFunnelStepId = self,
    MATCH_FUNNEL_STEPS = {
        [self.JOINED_MATCH] = {
            step = 1,
            name = "Joined Match"
        },
        [self.MATCH_COMPLETED] = {
            step = 2,
            name = "Match Completed"
        },
        [self.PLAYED_AGAIN] = {
            step = 3,
            name = "Played Again"
        }
    }
}
