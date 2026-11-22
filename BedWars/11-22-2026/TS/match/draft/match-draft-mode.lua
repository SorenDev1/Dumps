-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TWO_TEAMS = "TWO_TEAMS"
t1.TWO_TEAMS = "TWO_TEAMS"
self.MULTI_TEAM = "MULTI_TEAM"
t1.MULTI_TEAM = "MULTI_TEAM"

return {
    MatchDraftMode = self
}
