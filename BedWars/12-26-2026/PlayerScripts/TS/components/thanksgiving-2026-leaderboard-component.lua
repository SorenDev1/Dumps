-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CornucopiaLeaderboardUIWrapper = RuntimeLib.import(script, script.Parent.Parent, "controllers", "lobby", "game-event", "events", "thanksgiving-2026", "ui", "cornucopia-leaderboard-board").CornucopiaLeaderboardUIWrapper
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local Thanksgiving2026Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-constants").Thanksgiving2026Constants
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "Thanksgiving2026LeaderboardComponent"
    end
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 25
    -- upvalues: CornucopiaLeaderboardUIWrapper (copy), CreateRoduxApp (copy)
    p1.roactTree = CreateRoduxApp("Thanksgiving2026LeaderboardApp", CornucopiaLeaderboardUIWrapper, {}, {}, {
        Parent = p2
    })
end

function self.Destroy(p3) -- line: 30
    -- upvalues: src (copy)
    src.unmount(p3.roactTree)
end

self.Tag = Thanksgiving2026Constants.LEADERBOARD_TAG

return self
