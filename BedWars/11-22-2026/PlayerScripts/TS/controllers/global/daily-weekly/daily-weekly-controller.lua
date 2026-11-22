-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameReset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game-reset", "game-reset").GameReset
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "DailyWeeklyController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DailyWeeklyController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: ClientSyncEvents (copy), KnitController (copy), GameReset (copy)
    KnitController.KnitStart(p2)

    local v3 = GameReset.getResetTimeManager():getDailyResetId()

    GameReset.getResetTimeManager():poll(86400, 86400, function(p3) -- line: 28
        -- upvalues: v3 (copy), ClientSyncEvents (copy)
        ClientSyncEvents.DailyReset:fire(v3, p3)
    end)
end

KnitClient.CreateController(self.new())

return nil
