-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local LeaderboardUIWrapper = RuntimeLib.import(script, script.Parent.Parent, "controllers", "lobby", "leaderboard", "ui", "leaderboard-core").LeaderboardUIWrapper
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-meta")
local DEFAULT_LEADERBOARD_TO_DISPLAY, getLeaderboardsToDisplay = v1.DEFAULT_LEADERBOARD_TO_DISPLAY, v1.getLeaderboardsToDisplay
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes")
local Attribute, GetAttribute = v2.Attribute, v2.GetAttribute
local LeaderboardName = Attribute.new("LeaderboardName", t.optional(t.string))
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "LeaderboardComponent"
    end
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 26
    -- upvalues: LeaderboardUIWrapper (copy), CreateRoduxApp (copy), DEFAULT_LEADERBOARD_TO_DISPLAY (copy), getLeaderboardsToDisplay (copy), GetAttribute (copy), LeaderboardName (copy)
    GetAttribute(p2, LeaderboardName)
    p1.roactTree = CreateRoduxApp("LeaderboardApp", LeaderboardUIWrapper, {
        Leaderboards = getLeaderboardsToDisplay(),
        DefaultLeaderboard = DEFAULT_LEADERBOARD_TO_DISPLAY
    }, {}, {
        Parent = p2
    })
end

function self.Destroy(p3) -- line: 35
    -- upvalues: src (copy)
    src.unmount(p3.roactTree)
end

self.Tag = "Leaderboard"

return self
