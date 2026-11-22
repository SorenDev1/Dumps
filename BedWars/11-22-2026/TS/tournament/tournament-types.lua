-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RegionValues = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").RegionValues
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Division_III = 3
t1[3] = "Division_III"
self.Division_II = 2
t1[2] = "Division_II"
self.Division_I = 1
t1[1] = "Division_I"

return {
    TournamentDivision = self,
    DefaultTournamentTeamData = {
        leaderUserId = 0,
        name = "Tournament Team",
        weekId = "",
        version = 1,
        members = {},
        icon = EmoteType.BED_BREAK,
        matches = {},
        division = self.Division_III,
        region = RegionValues.NA,
        invitations = {}
    }
}
