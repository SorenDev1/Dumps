-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "DisasterController"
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
    p1.Name = "DisasterController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: default (copy), ClientSyncEvents (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:GetNamespace("Disaster"):OnEvent("DisasterBegan", function(p3) -- line: 28
        -- upvalues: default (copy), ClientSyncEvents (copy)
        default.Debug("Received disaster {disastertype}", p3.disasterType)
        ClientSyncEvents.DisasterBegan:fire(p3.disasterType, p3.endTime)
    end)
end

KnitClient.CreateController(self.new())

return nil
