-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.STATS = "stats"
t1.stats = "STATS"
self.CONTRIBUTION = "contribution"
t1.contribution = "CONTRIBUTION"
self.CLAN_WAR = "clan_war"
t1.clan_war = "CLAN_WAR"

return {
    ClanMemberDisplay = self
}
