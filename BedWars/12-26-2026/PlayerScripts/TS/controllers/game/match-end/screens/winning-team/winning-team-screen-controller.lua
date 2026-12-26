-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local MatchEndScreenController = RuntimeLib.import(script, script.Parent.Parent.Parent, "match-end-screen-controller").MatchEndScreenController
local WinningTeamWrapper = RuntimeLib.import(script, script.Parent, "ui", "winning-team").WinningTeamWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "WinningTeamScreenController"
    end,
    __index = MatchEndScreenController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: MatchEndScreenController (copy)
    MatchEndScreenController.constructor(p1, 1)
    p1.Name = "WinningTeamScreenController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: MatchEndScreenController (copy)
    MatchEndScreenController.KnitStart(p2)
end

function self.renderScreen(p3) -- line: 29
    -- upvalues: CreateRoduxApp (copy), WinningTeamWrapper (copy)
    if not p3.matchEndEvent then
        return nil
    end

    p3.tree = CreateRoduxApp("WinningTeam", WinningTeamWrapper, {
        WinningTeamId = p3.matchEndEvent.winningTeamId,
        NewLeaderboardPos = p3.matchEndEvent.newLeaderboardPosition,
        PreviousLeaderboardPos = p3.matchEndEvent.previousLeaderboardPosition,
        CustomTitleMessage = p3.matchEndEvent.customTitleMessage
    })
end

function self.unmountScreen(p4) -- line: 41
    -- upvalues: src (copy)
    if not p4.tree then
        return nil
    end

    src.unmount(p4.tree)
end

KnitClient.CreateController(self.new())

return nil
