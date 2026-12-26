-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MatchEndScreenController = RuntimeLib.import(script, script.Parent.Parent.Parent, "match-end-screen-controller").MatchEndScreenController
local RankedProgressBarApp = RuntimeLib.import(script, script.Parent, "ui", "ranked-progress-bar-app").RankedProgressBarApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "BlitzRankedScreenController"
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
    MatchEndScreenController.constructor(p1, 4)
    p1.Name = "BlitzRankedScreenController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: default (copy), MatchEndScreenController (copy)
    MatchEndScreenController.KnitStart(p2)
    default.Client:OnEvent("MatchRankReport", function(p3) -- line: 29
        -- upvalues: p2 (copy)
        p2.rankChangeDto = p3.rankChange
    end)
end

function self.renderScreen(p4) -- line: 33
    -- upvalues: Flamework (copy), KnitClient (copy), RankedProgressBarApp (copy)
    if not p4.rankChangeDto then
        KnitClient.Controllers.MatchEndController:skipCurrDisplay()

        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "MatchEndRankedProgression",
        app = RankedProgressBarApp
    }, {
        RankChangeData = p4.rankChangeDto
    })
end

function self.unmountScreen(_) -- line: 45
    -- upvalues: Flamework (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("MatchEndRankedProgression") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("MatchEndRankedProgression")
    end

    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("MatchEndProvisionalProgression") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("MatchEndProvisionalProgression")
    end
end

KnitClient.CreateController(self.new())

return nil
