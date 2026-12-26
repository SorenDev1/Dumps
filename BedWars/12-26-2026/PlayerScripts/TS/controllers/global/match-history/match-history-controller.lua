-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MatchHistoryModerationApp = RuntimeLib.import(script, script.Parent, "ui", "match-history-moderation-app").MatchHistoryModerationApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "MatchHistoryController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MatchHistoryController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: Flamework (copy), OfflinePlayerUtil (copy), KnitController (copy), default (copy), MatchHistoryModerationApp (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SendMatchHistoryToPlayer"):Connect(function(p3) -- line: 30
        -- upvalues: Flamework (copy), OfflinePlayerUtil (copy), MatchHistoryModerationApp (copy)
        local matchHistoryOwner, matchHistory = p3.matchHistoryOwner, p3.matchHistory

        OfflinePlayerUtil.getOfflinePlayersByUserIds({ matchHistoryOwner }):andThen(function(p4) -- line: 34
            -- upvalues: matchHistory (copy), Flamework (copy), MatchHistoryModerationApp (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "MatchHistoryApp",
                app = MatchHistoryModerationApp
            }, {
                player = p4[1],
                matchHistory = matchHistory
            })
        end)
    end)
end

function self.requestMatchHistory(_, p6) -- line: 46
    -- upvalues: default (copy)
    return default.Client:Get("RequestMatchHistory"):CallServerAsync(p6)
end

KnitClient.CreateController(self.new())

return nil
