-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.INFO = "Info"
t1.Info = "INFO"
self.TEAM = "Team"
t1.Team = "TEAM"
self.BRACKET = "Bracket"
t1.Bracket = "BRACKET"
self.INVITES = "Invites"
t1.Invites = "INVITES"
self.OUTBOUND_INVITES = "Outbound Invites"
t1["Outbound Invites"] = "OUTBOUND_INVITES"

return {
    TournamentAppTab = self
}
