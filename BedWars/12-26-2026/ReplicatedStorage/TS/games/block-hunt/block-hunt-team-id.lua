-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HUNTERS = "1"
t1["1"] = "HUNTERS"
self.HIDERS = "2"
t1["2"] = "HIDERS"

return {
    BlockHuntTeamId = self
}
