-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.PRE = 0
t1[0] = "PRE"
self.RUNNING = 1
t1[1] = "RUNNING"
self.POST = 2
t1[2] = "POST"

return {
    MatchState = self
}
