-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BED_ALARM = "bed_alarm"
t1.bed_alarm = "BED_ALARM"
self.BED_SHIELD = "bed_shield"
t1.bed_shield = "BED_SHIELD"

return {
    BedTeamUpgrade = self
}
