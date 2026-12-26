-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SUMMER2025_RIDDLE_1 = "summer2025_riddle_1"
t1.summer2025_riddle_1 = "SUMMER2025_RIDDLE_1"
self.SUMMER2025_RIDDLE_2 = "summer2025_riddle_2"
t1.summer2025_riddle_2 = "SUMMER2025_RIDDLE_2"
self.SUMMER2025_RIDDLE_3 = "summer2025_riddle_3"
t1.summer2025_riddle_3 = "SUMMER2025_RIDDLE_3"
self.SUMMER2025_RIDDLE_4 = "summer2025_riddle_4"
t1.summer2025_riddle_4 = "SUMMER2025_RIDDLE_4"

return {
    Riddle = self
}
