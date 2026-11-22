-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.INNOCENT = "1"
t1["1"] = "INNOCENT"
self.MURDERER = "2"
t1["2"] = "MURDERER"

return {
    MurderGameTeamId = self
}
