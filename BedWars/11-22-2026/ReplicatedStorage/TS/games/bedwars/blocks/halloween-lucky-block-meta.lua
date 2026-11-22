-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.STAGE_1 = 0
t1[0] = "STAGE_1"
self.STAGE_2 = 1
t1[1] = "STAGE_2"
self.STAGE_3 = 2
t1[2] = "STAGE_3"

return {
    HLBStage1Duration = 10,
    HLBStage2Duration = 10,
    HLBStage3Duration = 10,
    HLBBounceDuration = 1.5,
    HLBGrowthStage = self
}
