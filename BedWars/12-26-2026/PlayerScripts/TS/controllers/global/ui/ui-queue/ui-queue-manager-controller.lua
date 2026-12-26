-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local MaxPriorityQueue = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "datastructures", "out").MaxPriorityQueue
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "UiQueueManagerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: MaxPriorityQueue (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "UiQueueManagerController"
    p1.queueDelayTime = 1
    p1.initFinished = false
    p1.uiQueue = MaxPriorityQueue.new()
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: ClientSyncEvents (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.AppClose:connect(function(p3) -- line: 33
        -- upvalues: p2 (copy)
        if p3.appId ~= p2.activeAppId then
            return nil
        end

        p2.activeAppId = nil
        p2:mountNextUI()
    end)
    task.delay(p2.queueDelayTime, function() -- line: 42
        -- upvalues: p2 (copy)
        local v3 = p2.uiQueue:PopElement()

        if v3 then
            p2:mountApp(v3.Value)
        end

        p2.initFinished = true
    end)
end

function self.getActiveAppId(p4) -- line: 50
    return p4.activeAppId
end

function self.queueApp(p5, p6) -- line: 53
    if p5.initFinished and p5.activeAppId == nil then
        p5:mountApp(p6)

        return nil
    end

    local uiQueue = p5.uiQueue
    local t4 = {
        app = p6.app,
        props = p6.props
    }
    local priority = p6.priority

    if priority == nil then
        priority = 0
    end

    uiQueue:InsertWithPriority(t4, priority)
end

function self.mountNextUI(p7) -- line: 71
    local v4 = p7.uiQueue:PopElement()

    if v4 ~= nil then
        v4 = v4.Value
    end

    if v4 then
        p7:mountApp(v4)
    end
end

function self.mountApp(p8, p9) -- line: 81
    -- upvalues: Flamework (copy), default (copy), Players (copy)
    local shouldDisplay = p9.shouldDisplay

    if shouldDisplay then
        local shouldDisplay2 = p9.shouldDisplay

        if shouldDisplay2 ~= nil then
            shouldDisplay2 = shouldDisplay2()
        end

        shouldDisplay = not shouldDisplay2
    end

    if not shouldDisplay then
        local v5 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v5 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(p9.app, p9.props, nil, v5)

            if type(p9.app) == "string" then
                p8.activeAppId = p9.app
            else
                p8.activeAppId = p9.app.appId
            end

            return
        end

        default.Warn("[UiQueueManagerController] Timed out waiting for LocalPlayer.PlayerGui; skipping queued UI")
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
