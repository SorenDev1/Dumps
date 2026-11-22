-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "StatefulEntityDispatcherController"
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
    p1.Name = "StatefulEntityDispatcherController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitController (copy), default (copy), SharedSyncEvents (copy)
    KnitController.KnitStart(p2)
    default.Client:WaitFor("StatefulEntityDamage"):expect():Connect(function(p3, p4, p5) -- line: 28
        -- upvalues: SharedSyncEvents (copy)
        SharedSyncEvents.SharedStatefulEntityDamage:fire(p3, p4, p5)
    end)
    default.Client:WaitFor("StatefulEntityDeath"):expect():Connect(function(p6, p7, p8) -- line: 32
        -- upvalues: SharedSyncEvents (copy)
        SharedSyncEvents.SharedStatefulEntityDeath:fire(p6, p7, p8)
    end)
end

KnitClient.CreateController(self.new())

return nil
