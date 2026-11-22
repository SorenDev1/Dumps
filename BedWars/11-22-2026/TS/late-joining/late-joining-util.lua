-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Spectator = "Spectator"
t1.Spectator = "Spectator"
self.AllowPick = "AllowPick"
t1.AllowPick = "AllowPick"
self.Random = "Random"
t1.Random = "Random"
self.SmallestTeam = "SmallestTeam"
t1.SmallestTeam = "SmallestTeam"

return {
    LateJoinSetting = self
}
