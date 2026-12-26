-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AudioCategory, DeviceUtil = out.AudioManager, out.AudioCategory, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, RunService, SoundService = services.ContextActionService, services.Players, services.RunService, services.SoundService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "movement", "event", "move-mount-event")
local InputActionType, MoveMountDirection = v1.InputActionType, v1.MoveMountDirection
local MoveMountUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "movement", "move-mount-ui").MoveMountUI
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "player-control-module")
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local pid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "pid")
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "helicopter", "helicopter-missile")
local HelicopterMissile, MISSILE_FIRE_RATE = v3.HelicopterMissile, v3.MISSILE_FIRE_RATE
local MountFlightControls = RuntimeLib.import(script, script.Parent.Parent.Parent, "mount", "mount-flight-controls").MountFlightControls
local VehicleClient = RuntimeLib.import(script, script.Parent.Parent, "vehicle-client").VehicleClient
local _ = {
    CFrame.new(-2, 0, 0),
    CFrame.new(0, 0, 0),
    CFrame.new(2, 0, 0)
}

local function map(p1, p2, p3, p4, p5) -- line: 40
    return p4 + (p5 - p4) * ((p1 - p2) / (p3 - p2))
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 47
        return "HelicopterPilotClient"
    end,
    __index = VehicleClient
})

self.__index = self

function self.new(...) -- line: 53
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p6, p7, p8) -- line: 57
    -- upvalues: default (copy), AudioManager (copy), AudioCategory (copy), DeviceUtil (copy), KnitClient (copy), Maid (copy), make (copy), src (copy), Players (copy), RunService (copy), SoundService (copy), Workspace (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), MoveMountUI (copy), v2 (copy), pid (copy), PlaceUtil (copy), MountFlightControls (copy), VehicleClient (copy)
    VehicleClient.constructor(p6, p7)
    p6.maid = Maid.new()
    p6.pitchPid = pid.new(-5, 5, 0.04, 0, 0.03)
    p6.yawPid = pid.new(-10, 10, 0.009, 0, 0)
    p6.rollPid = pid.new(-10, 10, 0.07, 0, 0)
    p6.counterDriftPid = pid.new(-50, 50, 25, 0, 1)
    p6.levitationPid = pid.new(-400, 400, 20, 30, 0)
    p6.movePid = pid.new(-30, 30, 4, 0.5, 0)
    p6.heightGoal = 0
    p6.holdingUp = false
    p6.holdingDown = false
    p6.entryTime = Workspace:GetServerTimeNow()
    p6.enginePowerScale = 0.6
    p6.maid = Maid.new()

    local Character = Players.LocalPlayer.Character

    if not Character or not Character:FindFirstChild("Humanoid") then
        return nil
    end

    local Root = p7:FindFirstChild("Root")

    if not Root then
        return nil
    end

    if Workspace.CurrentCamera then
        Workspace.CurrentCamera.CameraSubject = Root
        Players.LocalPlayer.CameraMaxZoomDistance = 20
        Players.LocalPlayer.CameraMinZoomDistance = 20
        p6.maid:GiveTask(function() -- line: 88
            -- upvalues: Players (copy), Workspace (copy)
            Players.LocalPlayer.CameraMaxZoomDistance = 14
            Players.LocalPlayer.CameraMinZoomDistance = 0

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:FindFirstChild("Humanoid")
            end

            Workspace.CurrentCamera.CameraSubject = Character
        end)
    end

    local v6 = make("Attachment", {
        Parent = Root
    })

    p6.maid:GiveTask(function() -- line: 102
        -- upvalues: v6 (copy)
        v6:Destroy()
    end)
    p6.angularVelocity = make("AngularVelocity", {
        MaxTorque = 1e999,
        RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
        Attachment0 = v6,
        Parent = Root
    })
    p6.maid:GiveTask(function() -- line: 111
        -- upvalues: p6 (copy)
        p6.angularVelocity:Destroy()
    end)
    p6.worldSpaceForce = make("VectorForce", {
        Name = "WorldSpaceForce",
        ApplyAtCenterOfMass = true,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        Attachment0 = v6,
        Parent = p7
    })
    p6.maid:GiveTask(function() -- line: 121
        -- upvalues: p6 (copy)
        p6.worldSpaceForce:Destroy()
    end)
    p6.localSpaceForce = make("VectorForce", {
        Name = "LocalSpaceForce",
        ApplyAtCenterOfMass = true,
        RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
        Attachment0 = v6,
        Parent = Root
    })
    p6.maid:GiveTask(function() -- line: 131
        -- upvalues: p6 (copy)
        p6.localSpaceForce:Destroy()
    end)
    p6.levitationPid:Debug("LevitationPID", Workspace)
    p6.counterDriftPid:Debug("CounterDriftPID", Workspace)
    p6.pitchPid:Debug("PitchPID", Workspace)
    p6.rollPid:Debug("RollPID", Workspace)
    p6.movePid:Debug("MovePID", Workspace)
    p6.yawPid:Debug("YawPID", Workspace)
    p6.maid:GiveTask(p6.levitationPid)
    p6.maid:GiveTask(p6.counterDriftPid)
    p6.maid:GiveTask(p6.pitchPid)
    p6.maid:GiveTask(p6.rollPid)
    p6.maid:GiveTask(p6.movePid)
    p6.maid:GiveTask(p6.yawPid)
    p6.windAudioPlayer = AudioManager:createAudioPlayer("rbxassetid://" .. tostring(7910583431), {
        name = "WindSound",
        looping = true,
        play = true,
        volume = 0.25,
        category = AudioCategory.AMBIENCE,
        parent = SoundService
    })
    p6.heightGoal = Root.Position.Y
    p6.maid:GiveTask(RunService.Stepped:Connect(function(_, p10) -- line: 155
        -- upvalues: p6 (copy), p7 (copy), Root (copy), Workspace (copy), v2 (copy), PlaceUtil (copy)
        local _CFrame = Root.CFrame
        local CFramePosition = _CFrame.Position
        local v7 = _CFrame:VectorToObjectSpace(Root.AssemblyLinearVelocity)
        local v8, _, v9 = _CFrame:ToOrientation()
        local MoveVector = v2:GetMoveVector()
        local LookVector = _CFrame.LookVector
        local v10 = math.atan2(LookVector.Z, LookVector.X)
        local v11 = Root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
        local v12 = -math.sign(_CFrame:VectorToObjectSpace(v11).X)
        local v13 = v11.Magnitude * v12
        local _CFrame2 = CFrame
        local v14 = CFrame.new(-MoveVector.X, 0, 0)
        local v15 = _CFrame2.lookAt(CFramePosition, (_CFrame * v14).Position)
        local v16 = math.sin((os.clock())) * 0.7 + 0
        local v17 = if p6.holdingUp and not p6.holdingDown then 10
            elseif not p6.holdingDown then 0
            elseif p6.holdingUp then 0
            else -9

        p6.heightGoal = if PlaceUtil.isGameServer() then math.clamp(p6.heightGoal + v17 * p10, -50, 200) else p6.heightGoal + v17 * p10

        local v20 = p6.levitationPid:Calculate(p10, p6.heightGoal + v16, CFramePosition.Y)
        local Z2 = v7.Z
        local v21 = p6.counterDriftPid:Calculate(p10, 0, Z2)
        local v22 = 15 * -MoveVector.Z
        local v23 = p6.pitchPid:Calculate(p10, v22, (math.deg(v9)))
        local v27 = math.acos((LookVector:Dot(v15.LookVector))) * -math.round((math.clamp(LookVector:Cross(v15.LookVector).Y, -1, 1)))

        if v27 ~= v27 then
            v27 = 0
        end

        local v28, v29

        if MoveVector.Magnitude > 0.05 then
            local v31 = math.deg(v10 + v27)
            local yawPid = p6.yawPid

            if not (math.abs(MoveVector.X) > 0.1) then
                v31 = math.deg(v10)
            end

            v29 = yawPid:Calculate(p10, v31, (math.deg(v10)))
            v28 = -1 + 2 * ((v27 - -3.141592653589793) / 6.283185307179586)
        else
            v29 = 0
            v28 = 0
        end

        local v32 = 25 * v28
        local v33 = p6.rollPid:Calculate(p10, v32, (math.deg(v8)))
        local v34 = -36 + 76 * ((-MoveVector.Z - -0.9) / 1.9)
        local v35 = p6.movePid:Calculate(p10, v34, v13)
        local v36 = 0 + 0.5 * ((math.abs(v13) - 0) / 40)

        if p6.windAudioPlayer then
            p6.windAudioPlayer.Volume = v36
        end

        if not p6.holdingUp or p6.holdingDown then
            if not p6.holdingDown or p6.holdingDown then
            end

            p6.enginePowerScale -= p10 * 0.3
        else
            p6.enginePowerScale += p10 * 0.4
        end

        p6.enginePowerScale = math.clamp(p6.enginePowerScale, 0.6, 1)
        p6:setEnginePowerRatio(p6.enginePowerScale)

        if p7:GetAttribute("Dead") == true then
            p6.worldSpaceForce.Force = Vector3.new(0, 0, 0)
            p6.localSpaceForce.Force = Vector3.new(0, 0, 0)
            p6.angularVelocity.AngularVelocity = Vector3.new(0, 0, 0)
        else
            local AssemblyMass = Root.AssemblyMass
            local v38 = math.clamp((Workspace:GetServerTimeNow() - p6.entryTime) / 1, 0, 1)

            p6.worldSpaceForce.Force = Vector3.new(0, v20 * AssemblyMass * v38, 0)
            p6.localSpaceForce.Force = Vector3.new(-v35 * AssemblyMass, 0, v21 * AssemblyMass)
            p6.angularVelocity.AngularVelocity = Vector3.new(v33, v29, v23)
        end
    end))

    local v42 = MountFlightControls.bindUpDownControls()

    p6.maid:GiveTask(v42.bindActionMaid)
    p6.maid:GiveTask(v42.shouldFlyUpRef.Changed:Connect(function(p11) -- line: 250
        -- upvalues: p6 (copy)
        p6.holdingUp = p11

        return p6.holdingUp
    end))
    p6.maid:GiveTask(v42.shouldFlyDownRef.Changed:Connect(function(p12) -- line: 254
        -- upvalues: p6 (copy)
        p6.holdingDown = p12

        return p6.holdingDown
    end))
    p6.maid:GiveTask(ClientSyncEvents.MoveMountButtonChange:connect(function(p13) -- line: 258
        -- upvalues: p6 (copy), InputActionType (copy), MoveMountDirection (copy)
        local direction = p13.direction

        if direction == MoveMountDirection.UP then
            p6.holdingUp = p13.inputActionType == InputActionType.PRESS
        elseif direction == MoveMountDirection.DOWN then
            p6.holdingDown = p13.inputActionType == InputActionType.PRESS
        end
    end))

    if DeviceUtil.isMobileControls() then
        KnitClient.Controllers.MobileUiController:toggleMountMovementControls(true)
        p6.maid:GiveTask(function() -- line: 273
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.MobileUiController:toggleMountMovementControls(false)
        end)
    else
        local v44 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v44 then
            default.Warn("[HelicopterPilotClient] Missing local PlayerGui for vehicle UI")

            return nil
        end

        local v45 = src.mount(src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, { src.createElement(MoveMountUI) }), v44)

        p6.maid:GiveTask(function() -- line: 287
            -- upvalues: v45 (copy), src (copy)
            src.unmount(v45)
        end)
    end

    if p8 then
        p6:setupAttackHeli(p7, Root)
    end
end

function self.setupAttackHeli(p14, p15, p16) -- line: 295
    -- upvalues: Flamework (copy), SyncEventPriority (copy), ContextActionService (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), default2 (copy), HelicopterMissile (copy), MISSILE_FIRE_RATE (copy)
    local v46
    local n1 = 0
    local v47 = Random.new()

    local function v48() -- line: 299
        -- upvalues: p16 (copy), v47 (copy), Players (copy), default2 (copy), HelicopterMissile (copy)
        local v49 = if v47:NextNumber() < 0.5 then -1 else 1
        local v50 = v47:NextNumber(2.5, 6) * v49
        local _CFrame = p16.CFrame
        local v51 = CFrame.Angles(0, 1.5707963267948966, 0)
        local v52 = CFrame.new(v50, -3, -2)
        local v53 = _CFrame * v51 * v52
        local Position, LookVector = v53.Position, v53.LookVector

        HelicopterMissile.new(Position, LookVector, Players.LocalPlayer):fire(0, function() -- line: 309
        end)
        default2.Client:GetNamespace("Helicopter"):Get("FireMissile"):SendToServer(Position, LookVector)
    end

    local function v54() -- line: 312
        -- upvalues: p15 (copy), n1 (ref), v48 (copy), MISSILE_FIRE_RATE (copy)
        local v55 = time()

        if v55 - n1 < MISSILE_FIRE_RATE or p15:GetAttribute("Dead") or p15:GetAttribute("AttackEnergy") <= 0 then
            return nil
        end

        n1 = v55
        v48()
    end

    local v57 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "helicopter-attack",
        boundFunction = function(_, p18, _) -- boundFunction | line: 327
            -- upvalues: v46 (ref), v54 (copy), RunService (copy)
            if p18 == Enum.UserInputState.Begin then
                v46 = v46 or RunService.Heartbeat:Connect(v54)
            elseif (p18 == Enum.UserInputState.End or p18 == Enum.UserInputState.Cancel) and v46 then
                v46:Disconnect()
                v46 = nil
            end
        end,
        priority = Enum.ContextActionPriority.High.Value
    })

    p14.maid:GiveTask(v57)
    p14.maid:GiveTask(ClientSyncEvents.MobileSwordButtonPressed:setPriority(SyncEventPriority.HIGH):connect(function(p20) -- line: 342
        -- upvalues: v46 (ref), v54 (copy), RunService (copy)
        p20:setCancelled(true)

        if p20.state == "down" then
            v46 = v46 or RunService.Heartbeat:Connect(v54)
        elseif v46 then
            v46:Disconnect()
            v46 = nil
        end
    end))
    p14.maid:GiveTask(function() -- line: 355
        -- upvalues: v46 (ref), ContextActionService (copy)
        ContextActionService:UnbindAction("helicopter-attack")

        if v46 then
            v46:Disconnect()
        end
    end)
end

function self.onDisable(p21) -- line: 362
    p21.maid:DoCleaning()

    local hoverAudioPlayer = p21.hoverAudioPlayer

    if hoverAudioPlayer ~= nil then
        hoverAudioPlayer:Destroy()
    end

    local windAudioPlayer = p21.windAudioPlayer

    if windAudioPlayer ~= nil then
        windAudioPlayer:Destroy()
    end
end

return {
    HelicopterPilotClient = self
}
