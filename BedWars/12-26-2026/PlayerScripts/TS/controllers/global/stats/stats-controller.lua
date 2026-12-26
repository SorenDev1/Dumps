-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "StatsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "StatsController"
end

function self.KnitStart(_) -- line: 26
    -- upvalues: ClientStore (copy), default (copy)
    default.Client:WaitFor("FetchStats"):andThen(function(p3) -- line: 28
        -- upvalues: ClientStore (copy)
        local v3 = p3:CallServer()

        if not v3 then
            return nil
        end

        ClientStore:dispatch({
            type = "SetStats",
            globalStats = v3.globalStats,
            queues = v3.queues,
            rankStats = v3.rankStats,
            blitzRankRating = v3.blitzRankRating
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
