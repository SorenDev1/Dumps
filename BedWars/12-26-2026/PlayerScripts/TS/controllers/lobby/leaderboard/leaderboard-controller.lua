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
    -- upvalues: RuntimeLib (copy), ClientStore (copy), default (copy)
    local Leaderboard = default.Client:GetNamespace("Leaderboard")

    RuntimeLib.await(Leaderboard:WaitFor("OnLeaderboardsUpdate")):Connect(function(p4) -- line: 32
        -- upvalues: p3 (copy), ClientStore (copy)
        p3:updateLeaderboards(p4)

        local n1 = 0

        for _ in ClientStore:getState().Leaderboard.leaderboards do
            n1 += 1
        end

        local n2 = 0

        for _ in p4 do
            n2 += 1
        end

        if n1 < n2 then
            p3:requestLeaderboards()
        end
    end)
    RuntimeLib.await(p3:requestLeaderboards())
end)
self.requestLeaderboards = RuntimeLib.async(function(p5) -- line: 53
    -- upvalues: RuntimeLib (copy), default (copy)
    local Leaderboard = default.Client:GetNamespace("Leaderboard")
    local v3 = RuntimeLib.await(Leaderboard:WaitFor("RequestLeaderboardData"))
    local v4 = RuntimeLib.await(v3:CallServerAsync())

    if v4 then
        p5:updateLeaderboards(v4)
    end
end)

function self.updateLeaderboards(_, p7) -- line: 61
    -- upvalues: ClientStore (copy)
    ClientStore:dispatch({
        type = "UpdateAllLeaderboards",
        leaderboards = p7
    })
end

return {
    LeaderboardController = KnitClient.CreateController(self.new())
}
