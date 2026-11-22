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
local MountFlightControls = RuntimeLib.import(script, script.Parent.Parent.Parent, "mount", "mount-flight-controls").MountFlightControls
local VehicleClient = RuntimeLib.import(script, script.Parent.Parent, "vehicle-client").VehicleClient
local _ = {
    CFrame.new(-2, 0, 0),
    CFrame.new(0, 0, 0),
    CFrame.new(2, 0, 0)
}

local function map(p1, p2, p3, p4, p5) -- line: 38
    return p4 + (p5 - p4) * ((p1 - p2) / (p3 - p2))
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "UfoPilotClient"
    end,
    __index = VehicleClient
})

self.__index = self

function self.new(...) -- line: 51
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p6, p7) -- line: 55
    -- upvalues: default (copy), AudioManager (copy), AudioCategory (copy), DeviceUtil (copy), KnitClient (copy), Maid (copy), make (copy), src (copy), Players (copy), RunService (copy), SoundService (copy), Workspace (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), MoveMountUI (copy), v2 (copy), pid (copy), PlaceUtil (copy), MountFlightControls (copy), VehicleClient (copy)
    VehicleClient.constructor(p6, p7)
    p6.maid = Maid.new()
    p6.pitchPid = pid.new(-5, 5, 0.09, 0, 0.03)
    p6.yawPid = pid.new(-40, 40, 0.022, 0, 0)
    p6.rollPid = pid.new(-10, 10, 0.1, 0, 0)
    p6.counterDriftPid = pid.new(-50, 50, 35, 0, 1)
    p6.levitationPid = pid.new(-200, 400, 20, 30, 0)
    p6.movePid = pid.new(-30, 30, 4, 0.6, 0)
    p6.heightGoal = 0
    p6.holdingUp = false
    p6.holdingDown = false
    p6.entryTime = Workspace:GetServerTimeNow()
    p6.enginePowerScale = 1
    p6.maid = Maid.new()

    local Character = Players.LocalPlayer.Character

    if Character and Character:FindFirstChild("Humanoid") then
        local Root = p7:FindFirstChild("Root")

        if Root then
            if Workspace.CurrentCamera then
                Workspace.CurrentCamera.CameraSubject = Root
                Players.LocalPlayer.CameraMaxZoomDistance = 32
                Players.LocalPlayer.CameraMinZoomDistance = 32
                p6.maid:GiveTask(function() -- line: 86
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

            local v5 = make("Attachment", {
                Parent = Root
            })

            p6.maid:GiveTask(function() -- line: 100
                -- upvalues: v5 (copy)
                v5:Destroy()
            end)
            p6.angularVelocity = make("AngularVelocity", {
                MaxTorque = 1e999,
                RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
                Attachment0 = v5,
                Parent = Root
            })
            p6.maid:GiveTask(function() -- line: 109
                -- upvalues: p6 (copy)
                p6.angularVelocity:Destroy()
            end)
            p6.worldSpaceForce = make("VectorForce", {
                Name = "WorldSpaceForce",
                ApplyAtCenterOfMass = true,
                RelativeTo = Enum.ActuatorRelativeTo.World,
                Attachment0 = v5,
                Parent = p7
            })
            p6.maid:GiveTask(function() -- line: 119
                -- upvalues: p6 (copy)
                p6.worldSpaceForce:Destroy()
            end)
            p6.localSpaceForce = make("VectorForce", {
                Name = "LocalSpaceForce",
                ApplyAtCenterOfMass = true,
                RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
                Attachment0 = v5,
                Parent = Root
            })
            p6.maid:GiveTask(function() -- line: 129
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
            p6.heightGoal = Root.Position.Y + 30
            p6.maid:GiveTask(RunService.Stepped:Connect(function(_, p9) -- line: 154
                -- upvalues: p6 (copy), p7 (copy), Root (copy), Workspace (copy), v2 (copy), PlaceUtil (copy)
                local _CFrame = Root.CFrame
                local CFramePosition = _CFrame.Position
                local v6 = _CFrame:VectorToObjectSpace(Root.AssemblyLinearVelocity)
                local v7, _, v8 = _CFrame:ToOrientation()
                local MoveVector = v2:GetMoveVector()
                local LookVector = _CFrame.LookVector
                local v9 = math.atan2(LookVector.Z, LookVector.X)
                local v10 = Root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
                local v11 = -math.sign(_CFrame:VectorToObjectSpace(v10).X)
                local v12 = v10.Magnitude * v11
                local _CFrame2 = CFrame
                local v13 = CFrame.new(-MoveVector.X, 0, 0)
                local v14 = _CFrame2.lookAt(CFramePosition, (_CFrame * v13).Position)
                local v15 = math.sin((os.clock())) * 0.7 + 0
                local v16 = if p6.holdingUp and not p6.holdingDown then 20
                    elseif not p6.holdingDown then 0
                    elseif p6.holdingUp then 0
                    else -20

                p6.heightGoal = if PlaceUtil.isGameServer() then math.clamp(p6.heightGoal + v16 * p9, -50, 200) else p6.heightGoal + v16 * p9

                local v19 = p6.levitationPid:Calculate(p9, p6.heightGoal + v15, CFramePosition.Y)
                local Z2 = v6.Z
                local v20 = p6.counterDriftPid:Calculate(p9, 0, Z2)
                local v21 = 30 * -MoveVector.Z
                local v22 = p6.pitchPid:Calculate(p9, v21, (math.deg(v8)))
                local v26 = math.acos((LookVector:Dot(v14.LookVector))) * -math.round((math.clamp(LookVector:Cross(v14.LookVector).Y, -1, 1)))

                if v26 ~= v26 then
                    v26 = 0
                end

                local v27, v28

                if MoveVector.Magnitude > 0.05 then
                    local v30 = math.deg(v9 + v26)
                    local yawPid = p6.yawPid

                    if not (math.abs(MoveVector.X) > 0.1) then
                        v30 = math.deg(v9)
                    end

                    v28 = yawPid:Calculate(p9, v30, (math.deg(v9)))
                    v27 = -1 + 2 * ((v26 - -3.141592653589793) / 6.283185307179586)
                else
                    v28 = 0
                    v27 = 0
                end

                local v31 = 30 * v27
                local v32 = p6.rollPid:Calculate(p9, v31, (math.deg(v7)))
                local v33 = -63 + 133 * ((-MoveVector.Z - -0.9) / 1.9)
                local v34 = p6.movePid:Calculate(p9, v33, v12)
                local v35 = 0 + 0.5 * ((math.abs(v12) - 0) / 70)

                if p6.windAudioPlayer then
                    p6.windAudioPlayer.Volume = v35
                end

                if not p6.holdingUp or p6.holdingDown then
                    if not p6.holdingDown or p6.holdingDown then
                    end

                    p6.enginePowerScale -= p9 * 0.9
                else
                    p6.enginePowerScale += p9 * 0.98
                end

                p6.enginePowerScale = math.clamp(p6.enginePowerScale, 0.95, 1)
                p6:setEnginePowerRatio(p6.enginePowerScale)

                if p7:GetAttribute("Dead") == true then
                    p6.worldSpaceForce.Force = Vector3.new(0, 0, 0)
                    p6.localSpaceForce.Force = Vector3.new(0, 0, 0)
                    p6.angularVelocity.AngularVelocity = Vector3.new(0, 0, 0)
                else
                    local AssemblyMass = Root.AssemblyMass
                    local v37 = math.clamp((Workspace:GetServerTimeNow() - p6.entryTime) / 1, 0, 1)

                    p6.worldSpaceForce.Force = Vector3.new(0, v19 * AssemblyMass * v37, 0)
                    p6.localSpaceForce.Force = Vector3.new(-v34 * AssemblyMass, 0, v20 * AssemblyMass)
                    p6.angularVelocity.AngularVelocity = Vector3.new(v32, v28, v22)
                end
            end))

            local v41 = MountFlightControls.bindUpDownControls()

            p6.maid:GiveTask(v41.bindActionMaid)
            p6.maid:GiveTask(v41.shouldFlyUpRef.Changed:Connect(function(p10) -- line: 249
                -- upvalues: p6 (copy)
                p6.holdingUp = p10

                return p6.holdingUp
            end))
            p6.maid:GiveTask(v41.shouldFlyDownRef.Changed:Connect(function(p11) -- line: 253
                -- upvalues: p6 (copy)
                p6.holdingDown = p11

                return p6.holdingDown
            end))
            p6:setupUfoBeam(p7, Root)
            p6.maid:GiveTask(ClientSyncEvents.MoveMountButtonChange:connect(function(p12) -- line: 258
                -- upvalues: p6 (copy), InputActionType (copy), MoveMountDirection (copy)
                local direction = p12.direction

                if direction == MoveMountDirection.UP then
                    p6.holdingUp = p12.inputActionType == InputActionType.PRESS
                elseif direction == MoveMountDirection.DOWN then
                    p6.holdingDown = p12.inputActionType == InputActionType.PRESS
                end
            end))

            if DeviceUtil.isMobileControls() then
                KnitClient.Controllers.MobileUiController:toggleMountMovementControls(true)
                p6.maid:GiveTask(function() -- line: 273
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.MobileUiController:toggleMountMovementControls(false)
                end)

                return
            end

            local v43 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v43 then
                local v44 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, { src.createElement(MoveMountUI) }), v43)

                p6.maid:GiveTask(function() -- line: 287
                    -- upvalues: v44 (copy), src (copy)
                    src.unmount(v44)
                end)

                return
            end

            default.Warn("[UfoPilotClient] Missing local PlayerGui for vehicle UI")
        end
    end

    return nil
end

function self.setupUfoBeam(p13, p14, _) -- line: 292
    -- upvalues: Flamework (copy), SyncEventPriority (copy), ContextActionService (copy), RunService (copy), ClientSyncEvents (copy), default2 (copy)
    local v45
    local n1 = 0

    local function v46() -- line: 295
        -- upvalues: p14 (copy), n1 (ref), default2 (copy)
        local v47 = time()

        if v47 - n1 < 0.25 or p14:GetAttribute("Dead") or p14:GetAttribute("TractorBeamEnergy") <= 0 then
            return nil
        end

        n1 = v47
        default2.Client:GetNamespace("Ufo"):Get("TractorBeamEvent"):SendToServer()
    end

    local v49 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "ufo-attack",
        boundFunction = function(_, p17, _) -- boundFunction | line: 310
            -- upvalues: v45 (ref), v46 (copy), RunService (copy)
            if p17 == Enum.UserInputState.Begin then
                v45 = v45 or RunService.Heartbeat:Connect(v46)
            elseif (p17 == Enum.UserInputState.End or p17 == Enum.UserInputState.Cancel) and v45 then
                v45:Disconnect()
                v45 = nil
            end
        end
    })

    p13.maid:GiveTask(v49)
    p13.maid:GiveTask(ClientSyncEvents.MobileSwordButtonPressed:setPriority(SyncEventPriority.HIGH):connect(function(p19) -- line: 324
        -- upvalues: v45 (ref), v46 (copy), RunService (copy)
        p19:setCancelled(true)

        if p19.state == "down" then
            v45 = v45 or RunService.Heartbeat:Connect(v46)
        elseif v45 then
            v45:Disconnect()
            v45 = nil
        end
    end))
    p13.maid:GiveTask(function() -- line: 337
        -- upvalues: v45 (ref), ContextActionService (copy)
        ContextActionService:UnbindAction("ufo-attack")

        if v45 then
            v45:Disconnect()
        end
    end)
end

function self.onDisable(p20) -- line: 344
    p20.maid:DoCleaning()

    local hoverAudioPlayer = p20.hoverAudioPlayer

    if hoverAudioPlayer ~= nil then
        hoverAudioPlayer:Destroy()
    end

    local windAudioPlayer = p20.windAudioPlayer

    if windAudioPlayer ~= nil then
        windAudioPlayer:Destroy()
    end
end

return {
    UfoPilotClient = self
}
