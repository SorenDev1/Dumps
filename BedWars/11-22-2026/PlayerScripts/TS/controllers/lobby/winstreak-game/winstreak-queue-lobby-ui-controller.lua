-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local WinstreakBoard = RuntimeLib.import(script, script.Parent, "ui", "winstreak-board").WinstreakBoard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "WinstreakQueueLobbyUiController"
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
    p1.Name = "WinstreakQueueLobbyUiController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitClient (copy), KnitController (copy), QueueType (copy), WinstreakBoard (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.QueueUiBoardController:mountUI(QueueType.WINSTREAK_1v1, WinstreakBoard, function(p3) -- line: 27
        -- upvalues: QueueType (copy)
        local v3 = p3.Leaderboard.queues[QueueType.WINSTREAK_1v1]

        if v3 ~= nil then
            v3 = v3.currentWinStreak
        end

        if v3 == nil then
            v3 = 0
        end

        return {
            streak = v3
        }
    end)
end

KnitClient.CreateController(self.new())

return nil
