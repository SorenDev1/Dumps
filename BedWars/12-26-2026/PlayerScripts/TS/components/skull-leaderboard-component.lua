-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local SkullLeaderboardUIWrapper = RuntimeLib.import(script, script.Parent.Parent, "controllers", "global", "event", "weekly-events", "skull-drops", "ui", "skull-leaderboard-core").SkullLeaderboardUIWrapper
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local RobloxLeaderboardEnum = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "roblox-leaderboards").RobloxLeaderboardEnum
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes")
local Attribute, GetAttribute = v1.Attribute, v1.GetAttribute
local LeaderboardName = Attribute.new("LeaderboardName", t.optional(t.string))
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "LeaderboardComponent"
    end
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 24
    -- upvalues: SkullLeaderboardUIWrapper (copy), CreateRoduxApp (copy), RobloxLeaderboardEnum (copy), GetAttribute (copy), LeaderboardName (copy)
    GetAttribute(p2, LeaderboardName)
    p1.roactTree = CreateRoduxApp("SkullLeaderboardApp", SkullLeaderboardUIWrapper, {
        Leaderboards = { RobloxLeaderboardEnum.MARROWS_MADNESS },
        DefaultLeaderboard = RobloxLeaderboardEnum.MARROWS_MADNESS
    }, {}, {
        Parent = p2
    })
end

function self.Destroy(p3) -- line: 33
    -- upvalues: src (copy)
    src.unmount(p3.roactTree)
end

self.Tag = "crypt-Leaderboard"

return self
