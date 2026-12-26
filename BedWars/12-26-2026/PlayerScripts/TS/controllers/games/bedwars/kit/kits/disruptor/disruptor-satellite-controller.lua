-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local SatelliteStateVariant = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "zenith", "satellite-state-variant").SatelliteStateVariant
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local pid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "pid")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "DisruptorSatelliteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DisruptorSatelliteController"
    p1.satellites = {}
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("UpdateZenithSatellite"):Connect(function(p3, p4) -- line: 37
        -- upvalues: p2 (copy)
        p2:changeCircleOrigin(p4, p3)
    end)
    default.Client:Get("SpawnZenithSatellite"):Connect(function(p5, p6) -- line: 40
        -- upvalues: p2 (copy)
        p2:spawnSatellite(p5, p6, {
            circlingRadius = 100,
            circleOrigin = p5
        })

        if not p2.satelliteHeartbeat then
            p2:startSatelliteHeartbeat()
        end
    end)
    default.Client:Get("RemoveZenithSatellite"):Connect(function(p7) -- line: 50
        -- upvalues: p2 (copy)
        p2:destroySatellite(p7)

        if #p2.satellites ~= 0 then
            return
        end

        local satelliteHeartbeat = p2.satelliteHeartbeat

        if satelliteHeartbeat ~= nil then
            satelliteHeartbeat:Disconnect()
        end

        p2.satelliteHeartbeat = nil
    end)
end

function self.startSatelliteHeartbeat(p8) -- line: 62
    -- upvalues: RunService (copy)
    local connection = RunService.Heartbeat:Connect(function(p9) -- line: 63
        -- upvalues: p8 (copy)
        debug.profilebegin("satellite-service")

        for _, v3 in p8.satellites do
            v3.elapsedTime += p9

            if v3.instance then
                local Pivot = v3.instance:GetPivot()
                local v4

                if v3.state.type == "circling" then
                    local circlingRadius = v3.circlingRadius

                    if circlingRadius == nil then
                        circlingRadius = 300
                    end

                    local v9 = v3.circleOrigin + Vector3.new(math.sin(v3.elapsedTime / 4.5) * circlingRadius, 0, math.cos(v3.elapsedTime / 4.5) * circlingRadius)
                    local v10 = Pivot.Position - v9
                    local circlingPid = v3.circlingPid
                    local Magnitude = v10.Magnitude
                    local speedMultiplier = v3.speedMultiplier

                    if speedMultiplier == nil then
                        speedMultiplier = 1
                    end

                    local v11 = circlingPid:Calculate(p9, Magnitude * speedMultiplier, 0)

                    v4 = Vector3.new(0, 0.01, 0) + (v9 - Pivot.Position).Unit * v11
                else
                    v4 = Vector3.new(0, 0.01, 0)
                end

                local v12 = (Pivot * CFrame.new(0, 0, -10)).Position + v4 - Pivot.Position
                local Unit, Magnitude = v12.Unit, v12.Magnitude

                v3.linearVelocity.VectorVelocity = Unit * Magnitude

                local Propeller = v3.instance:FindFirstChild("Propeller")

                if if Propeller == nil then Propeller else Propeller:IsA("BasePart") then
                    Propeller.Orientation += Vector3.new(0, 10, 0)
                end
            end
        end

        debug.profileend()
    end)

    p8.satelliteHeartbeat = connection

    return connection
end

function self.spawnSatellite(p10, p11, p12, p13) -- line: 121
    -- upvalues: GameQueryUtil (copy), KnitServer (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), SatelliteStateVariant (copy), pid (copy)
    local v13 = if p11 == nil then Vector3.new() else p11
    local clone = ReplicatedStorage.Assets.Misc.Satellite:Clone()

    GameQueryUtil:setQueryIgnored(clone, true)

    local Propeller = clone:FindFirstChild("Propeller")

    if if Propeller == nil then Propeller else Propeller:IsA("BasePart") then
        Propeller.CanCollide = false
    end

    clone.Base.CanCollide = false
    clone.Neon.CanCollide = false

    local PrimaryPart = clone.PrimaryPart

    PrimaryPart.CanCollide = false

    local v14 = make("Attachment", {
        Parent = PrimaryPart
    })
    local v15 = make("Attachment", {
        Parent = Workspace.Terrain
    })
    local v16 = make("LinearVelocity", {
        Parent = PrimaryPart,
        MaxForce = PrimaryPart.AssemblyMass * 1E+08,
        Attachment0 = v14
    })
    local v17 = make("AlignOrientation", {
        Responsiveness = 13,
        Parent = PrimaryPart,
        Attachment0 = v14,
        Attachment1 = v15,
        MaxTorque = PrimaryPart.AssemblyMass * 1E+08
    })

    clone:PivotTo(CFrame.new(v13))
    clone.Parent = Workspace

    local v18 = if p13 == nil then p13 else p13.circleOrigin

    if v18 == nil then
        local v19 = KnitServer.Services.MapService:waitForMapDocument()
        local respawn_view = v19:getLocationConfig("respawn_view")

        if respawn_view ~= nil then
            respawn_view = respawn_view:getWorldCFrame()
        end

        if not respawn_view then
            local center = v19:getLocationConfig("center")

            if center ~= nil then
                center = center:getWorldCFrame() + Vector3.new(0, 150, 0)
            end

            respawn_view = center
        end

        v18 = ((respawn_view or CFrame.new()) * CFrame.new(0, 160, 0)).Position
    end

    local v20 = pid.new(20, 50, 0.8, 0, 0)

    v20:Debug("CircleAccelPID", Workspace)
    pid.new(20, 400, 1, 0, 0):Debug("DivingAccelPID", Workspace)
    clone:SetAttribute("circling", nil)

    local t4 = {
        elapsedTime = 0,
        instance = clone,
        alignOrientation = v17,
        rotationAttachment = v15,
        linearVelocity = v16,
        circleOrigin = v18,
        circlingPid = v20,
        circlingRadius = if p13 == nil then p13 else p13.circlingRadius
    }

    t4.state = SatelliteStateVariant.circling({})
    t4.speedMultiplier = if p13 == nil then p13 else p13.speedMultiplier
    t4.player = p12
    table.insert(p10.satellites, t4)

    return t4
end

function self.destroySatellite(p14, p15) -- line: 216
    local v21

    for v22, v23 in p14.satellites do
        local _ = v22 - 1

        if v23.player == p15 == true then
            v21 = v23
            break
        end

        v21 = nil
    end

    if not v21 then
        return
    end

    local satellites = p14.satellites
    local v24 = (table.find(p14.satellites, v21) or 0) - 1

    table.remove(satellites, v24 + 1)
    v21.instance:Destroy()
end

function self.changeCircleOrigin(p16, p17, p18) -- line: 238
    local v25

    for v26, v27 in p16.satellites do
        local _ = v26 - 1

        if v27.player == p17 == true then
            v25 = v27
            break
        end

        v25 = nil
    end

    if v25 then
        v25.circleOrigin = p18
    end
end

KnitClient.CreateController(self.new())

return nil
