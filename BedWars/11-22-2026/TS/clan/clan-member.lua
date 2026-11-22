-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.MEMBER = 0
t1[0] = "MEMBER"
self.OFFICER = 1
t1[1] = "OFFICER"
self.ADMIN = 2
t1[2] = "ADMIN"
self.LEADER = 3
t1[3] = "LEADER"

return {
    ClanMemberRank = self
}
