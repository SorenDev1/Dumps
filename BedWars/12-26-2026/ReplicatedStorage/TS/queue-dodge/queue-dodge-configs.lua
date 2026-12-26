-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.RANKED = "ranked"
t1.ranked = "RANKED"
self.ALL_RANDOM_KIT = "all_random_kit"
t1.all_random_kit = "ALL_RANDOM_KIT"

local t4 = {
    [self.RANKED] = {
        badBehaviorRangeSec = 86400,
        queueRestrictionDurations = { 0, 120, 600, 1800, 21600, 43200 }
    },
    [self.ALL_RANDOM_KIT] = {
        badBehaviorRangeSec = 86400,
        queueRestrictionDurations = { 0, 0, 120, 300, 600, 1800 }
    }
}

return {
    QueueDodgePenaltyType = self,
    QueueDodgeConfigs = t4,
    getQueueDodgeConfig = function(p1) -- line: 23
        -- upvalues: t4 (copy)
        return t4[p1]
    end
}
