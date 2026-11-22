-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.FIRST_JOINED = "FIRST_JOINED"
t1.FIRST_JOINED = "FIRST_JOINED"
self.FIRST_QUEUED = "FIRST_QUEUED"
t1.FIRST_QUEUED = "FIRST_QUEUED"
self.FIRST_JOINED_MATCH = "FIRST_JOINED_MATCH"
t1.FIRST_JOINED_MATCH = "FIRST_JOINED_MATCH"
self.FIRST_MATCH_COMPLETED = "FIRST_MATCH_COMPLETED"
t1.FIRST_MATCH_COMPLETED = "FIRST_MATCH_COMPLETED"
self.SECOND_JOINED_MATCH = "SECOND_JOINED_MATCH"
t1.SECOND_JOINED_MATCH = "SECOND_JOINED_MATCH"

return {
    ONBOARDING_FUNNEL_NAME = "Onboarding Funnel",
    OnboardingFunnelStepId = self,
    ONBOARDING_FUNNEL_STEPS = {
        [self.FIRST_JOINED] = {
            step = 1,
            name = "First Joined"
        },
        [self.FIRST_QUEUED] = {
            step = 2,
            name = "First Queued"
        },
        [self.FIRST_JOINED_MATCH] = {
            step = 3,
            name = "First Joined Match"
        },
        [self.FIRST_MATCH_COMPLETED] = {
            step = 4,
            name = "First Match Completed"
        },
        [self.SECOND_JOINED_MATCH] = {
            step = 5,
            name = "Second Joined Match"
        }
    }
}
