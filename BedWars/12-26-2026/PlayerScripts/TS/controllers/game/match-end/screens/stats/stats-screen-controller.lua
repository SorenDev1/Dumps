-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MatchEndScreenController = RuntimeLib.import(script, script.Parent.Parent.Parent, "match-end-screen-controller").MatchEndScreenController
local MatchEndStatsWrapper = RuntimeLib.import(script, script.Parent, "ui", "match-end-stats").MatchEndStatsWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "StatsScreenController"
    end,
    __index = MatchEndScreenController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: MatchEndScreenController (copy)
    MatchEndScreenController.constructor(p1, 6)
    p1.Name = "StatsScreenController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: default (copy), MatchEndScreenController (copy)
    MatchEndScreenController.KnitStart(p2)
    default.Client:OnEvent("MatchEndEvent", function(_) -- line: 29
        -- upvalues: p2 (copy), default (copy)
        p2.trackedStats = default.Client:Get("GetMatchStats"):CallServer()
    end)
end

function self.renderScreen(p4) -- line: 34
    -- upvalues: CreateRoduxApp (copy), MatchEndStatsWrapper (copy)
    if not p4.matchEndEvent then
        return nil
    end

    if not p4.tree then
        p4.tree = CreateRoduxApp("MatchEndStats", MatchEndStatsWrapper, {
            PreviousLeaderboardPosition = p4.matchEndEvent.previousLeaderboardPosition,
            NewLeaderboardPosition = p4.matchEndEvent.newLeaderboardPosition,
            TrackedStats = p4.trackedStats,
            WinningTeamId = p4.matchEndEvent.winningTeamId
        })
    end
end

function self.unmountScreen(p5) -- line: 47
    -- upvalues: src (copy)
    if p5.tree then
        src.unmount(p5.tree)
        p5.tree = nil
    end
end

KnitClient.CreateController(self.new())

return nil
