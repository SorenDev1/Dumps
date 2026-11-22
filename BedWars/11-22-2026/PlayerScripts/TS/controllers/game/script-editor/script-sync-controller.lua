-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "ScriptSyncController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: Signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ScriptSyncController"
    p1.tokenRequested = false
    p1.tokenRequestGeneration = 0
    p1.syncTokenGenerated = Signal.new()
    p1.syncTokenCleared = Signal.new()
    p1.syncTokenRequestFailed = Signal.new()
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: KnitController (copy), default (copy)
    default.Client:OnEvent("ScriptSyncEnabled", function(p3) -- line: 33
        -- upvalues: p2 (copy)
        p2.tokenRequested = false
        p2.tokenRequestGeneration += 1
        p2.syncToken = p3.syncToken
        p2.syncTokenGenerated:Fire(p3.syncToken)
    end)
    default.Client:OnEvent("ScriptSyncDisabled", function() -- line: 39
        -- upvalues: p2 (copy)
        p2.tokenRequested = false
        p2.tokenRequestGeneration += 1
        p2.syncToken = nil
        p2.syncTokenCleared:Fire()
    end)
    KnitController.KnitStart(p2)
end

function self.sendSyncEnableRequest(p4) -- line: 47
    -- upvalues: default (copy)
    if p4.tokenRequested then
        return false
    end

    p4.tokenRequested = true
    p4.tokenRequestGeneration += 1

    local tokenRequestGeneration = p4.tokenRequestGeneration

    default.Client:Get("ScriptSyncEnableRequest"):SendToServer()
    task.delay(15, function() -- line: 55
        -- upvalues: p4 (copy), tokenRequestGeneration (copy)
        if not p4.tokenRequested or tokenRequestGeneration ~= p4.tokenRequestGeneration then
            return nil
        end

        p4.tokenRequested = false
        p4.syncTokenRequestFailed:Fire()
    end)

    return true
end

function self.isSyncTokenRequestPending(p5) -- line: 64
    return p5.tokenRequested
end

KnitClient.CreateController(self.new())

return nil
