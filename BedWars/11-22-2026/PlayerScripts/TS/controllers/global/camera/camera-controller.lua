-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "CameraController"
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
    p1.Name = "CameraController"
    p1.cameraSubjectMap = {}
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.registerCameraSubject(p3, p4, p5, p6) -- line: 30
    p3.cameraSubjectMap[p4] = {
        priority = p5,
        subject = p6
    }
    p3:setCameraSubject()
end

function self.deregisterCameraSubject(p7, p8) -- line: 40
    p7.cameraSubjectMap[p8] = nil
    p7:setCameraSubject()
end

function self.setZoom(_, p10) -- line: 46
    -- upvalues: Players (copy)
    local CameraMaxZoomDistance, CameraMinZoomDistance = Players.LocalPlayer.CameraMaxZoomDistance, Players.LocalPlayer.CameraMinZoomDistance

    Players.LocalPlayer.CameraMinZoomDistance = p10
    Players.LocalPlayer.CameraMaxZoomDistance = p10
    Players.LocalPlayer.CameraMaxZoomDistance = CameraMaxZoomDistance
    Players.LocalPlayer.CameraMinZoomDistance = CameraMinZoomDistance
end

function self.setMaxZoom(_, p12) -- line: 55
    -- upvalues: Players (copy)
    Players.LocalPlayer.CameraMaxZoomDistance = p12
end

function self.setMinZoom(_, p14) -- line: 58
    -- upvalues: Players (copy)
    Players.LocalPlayer.CameraMinZoomDistance = p14
end

function self.setCameraSubject(p15) -- line: 61
    -- upvalues: Players (copy), Workspace (copy)
    local n1 = -1
    local v3

    for v4, v5 in p15.cameraSubjectMap do
        if v5.priority > n1 then
            v3 = v4
            n1 = v5.priority
        end
    end

    if v3 then
        local v6 = p15.cameraSubjectMap[v3]

        if v6 ~= nil then
            v6 = v6.subject
        end

        Workspace.CurrentCamera.CameraSubject = v6
    else
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("Humanoid")
        end

        Workspace.CurrentCamera.CameraSubject = Character
    end
end

KnitClient.CreateController(self.new())

return nil
