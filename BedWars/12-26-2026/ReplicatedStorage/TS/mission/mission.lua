-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DAILY = "daily"
t1.daily = "DAILY"
self.WEEKLY = "weekly"
t1.weekly = "WEEKLY"

return {
    MissionIntervalType = self
}
