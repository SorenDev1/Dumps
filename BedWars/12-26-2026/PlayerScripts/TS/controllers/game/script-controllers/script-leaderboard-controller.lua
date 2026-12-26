-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ScriptLeaderboardContainer = RuntimeLib.import(script, script.Parent, "ui", "script-leaderboard-container").ScriptLeaderboardContainer
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "ScriptLeaderboardController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 25
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "ScriptLeaderboardController"
    p1.leaderboard = {}
    p1.leaderboardGUIMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("CreateScriptLeaderboard", function() -- line: 33
        -- upvalues: p2 (copy)
        p2:mountLeaderboardGUI()
    end)
    default2.Client:OnEvent("UpdateScriptLeaderboard", function(p3) -- line: 36
        -- upvalues: p2 (copy)
        p2.leaderboard = p3.leaderboard
        p2:mountLeaderboardGUI()
    end)
end

function self.mountLeaderboardGUI(p4) -- line: 41
    -- upvalues: default (copy), src (copy), Players (copy), ScriptLeaderboardContainer (copy)
    p4.leaderboardGUIMaid:DoCleaning()

    local leaderboard = p4.leaderboard
    local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v3 then
        default.Warn("ScriptLeaderboardController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    local v4 = src.mount(src.createElement(ScriptLeaderboardContainer, {
        leaderboard = leaderboard
    }), v3)

    p4.leaderboardGUIMaid:GiveTask(function() -- line: 52
        -- upvalues: v4 (copy), src (copy)
        src.unmount(v4)
    end)
end

KnitClient.CreateController(self.new())

return nil
