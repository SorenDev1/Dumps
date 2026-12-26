-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "EventMissionsController"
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
    -- upvalues: Signal (copy), KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "EventMissionsController"
    p1.eventRemotes = default.Client:GetNamespace("Event")
    p1.missionsUpdate = p1.eventRemotes:Get("ActiveEventMissionsUpdate")
    p1.activeMissions = {}
    p1.missionDataReceivedSignal = Signal.new()
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p2)
    p2.missionsUpdate:Connect(function(p3) -- line: 33
        -- upvalues: p2 (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "SetEventPartial",
            data = {
                activeMissions = p3
            }
        })
        p2.activeMissions = p3
        p2.missionDataReceivedSignal:Fire(p3)
    end)
end

function self.waitForMissionData(p4) -- line: 44
    if next(p4.activeMissions) == nil then
        return (p4.missionDataReceivedSignal:Wait())
    end

    return p4.activeMissions
end

function self.getEventActiveMissions(p5, p6) -- line: 51
    return p5.activeMissions[p6]
end

function self.claimMission(p7, p8, p9) -- line: 56
    local v3 = p7.eventRemotes:Get("ClaimMission"):CallServer(p8.id, p9)

    if v3 == nil then
        v3 = false
    end

    return v3
end

KnitClient.CreateController(self.new())

return nil
