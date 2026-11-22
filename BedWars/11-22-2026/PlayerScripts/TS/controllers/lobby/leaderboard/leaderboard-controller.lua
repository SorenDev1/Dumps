-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "LeaderboardController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "LeaderboardController"
end

self.KnitStart = RuntimeLib.async(function(p2) -- line: 26
    p2:setupLeaderboardBoards()
end)
self.setupLeaderboardBoards = RuntimeLib.async(function(p3) -- line: 29
    -- upvalues: RuntimeLib (copy), default (copy)
    local Leaderboard = default.Client:GetNamespace("Leaderboard")

    RuntimeLib.await(Leaderboard:WaitFor("OnLeaderboardsUpdate")):Connect(function(p4) -- line: 32
        -- upvalues: p3 (copy)
        return p3:updateLeaderboards(p4)
    end)

    local v3 = RuntimeLib.await(Leaderboard:WaitFor("RequestLeaderboardData"))

    p3:updateLeaderboards((RuntimeLib.await(v3:CallServerAsync())))
end)

function self.updateLeaderboards(_, p6) -- line: 40
    -- upvalues: ClientStore (copy)
    ClientStore:dispatch({
        type = "UpdateAllLeaderboards",
        leaderboards = p6
    })
end

return {
    LeaderboardController = KnitClient.CreateController(self.new())
}
