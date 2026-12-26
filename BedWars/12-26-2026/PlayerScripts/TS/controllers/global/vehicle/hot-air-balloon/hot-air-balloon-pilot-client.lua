-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, SoundService, Workspace = services.Players, services.RunService, services.SoundService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "movement", "event", "move-mount-event")
local InputActionType, MoveMountDirection = v1.InputActionType, v1.MoveMountDirection
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "player-control-module")
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local pid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "pid")
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local MountFlightControls = RuntimeLib.import(script, script.Parent.Parent.Parent, "mount", "mount-flight-controls").MountFlightControls
local VehicleClient = RuntimeLib.import(script, script.Parent.Parent, "vehicle-client").VehicleClient
local HotAirBalloonUi = RuntimeLib.import(script, script.Parent, "hot-air-balloon-ui").HotAirBalloonUi
local HOT_AIR_BALLOON_SPEED, HOT_AIR_BALLOON_YAW_MULTIPLIER = BalanceFile.HOT_AIR_BALLOON_SPEED, BalanceFile.HOT_AIR_BALLOON_YAW_MULTIPLIER

local function map(p1, p2, p3, p4, p5) -- line: 34
    return p4 + (p5 - p4) * ((p1 - p2) / (p3 - p2))
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "HotAirBalloonPilot"
    end,
    __index = VehicleClient
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p6, p7) -- line: 51
    -- upvalues: Flamework (copy), default (copy), AudioCategory (copy), AudioManager (copy), Maid (copy), make (copy), src (copy), Players (copy), RunService (copy), SoundService (copy), Workspace (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), v2 (copy), GameSound (copy), pid (copy), PlaceUtil (copy), MountFlightControls (copy), VehicleClient (copy), HotAirBalloonUi (copy), HOT_AIR_BALLOON_SPEED (copy), HOT_AIR_BALLOON_YAW_MULTIPLIER (copy)
    VehicleClient.constructor(p6, p7)
    p6.maid = Maid.new()
    p6.pitchPid = pid.new(-5, 5, 0.09, 0, 0.03)
    p6.yawPid = pid.new(-40, 40, 0.022, 0, 0)
    p6.rollPid = pid.new(-10, 10, 0.1, 0, 0)
    p6.counterDriftPid = pid.new(-100, 100, 35, 0, 1)
    p6.levitationPid = pid.new(-200, 400, 20, 30, 0)
    p6.movePid = pid.new(-30, 30, 4, 0.6, 0)
    p6.heightGoal = 0
    p6.holdingUp = false
    p6.holdingDown = false
    p6.entryTime = Workspace:GetServerTimeNow()
    p6.enginePowerScale = 1
    p6.defaultCameraMaxZoomDistance = 14
    p6.defaultCameraMinZoomDistance = 0.5
    p6.thrusterLoopAudioPlayer = AudioManager:playAudioPlayer(GameSound.HOT_AIR_BALLOON_THRUSTER_LOOP, {
        volumeMultiplier = 0.4,
        looped = true
    })
    p6.maid = Maid.new()

    local Character = Players.LocalPlayer.Character

    if Character and Character:FindFirstChild("Humanoid") then
        local Root = p7:FindFirstChild("Root")

        if Root then
            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera then
                p6.defaultCameraMaxZoomDistance = 14
                p6.defaultCameraMinZoomDistance = 0
                CurrentCamera.CameraSubject = Root
                Players.LocalPlayer.CameraMinZoomDistance = 24
                Players.LocalPlayer.CameraMaxZoomDistance = 44
                p6.maid:GiveTask(function() -- line: 92
                    -- upvalues: p6 (copy), CurrentCamera (copy), Players (copy)
                    local Character = Players.LocalPlayer.Character

                    CurrentCamera.CameraSubject = if Character ~= nil then Character:FindFirstChild("Humanoid") else Character
                    Players.LocalPlayer.CameraMinZoomDistance = p6.defaultCameraMinZoomDistance
                    Players.LocalPlayer.CameraMaxZoomDistance = p6.defaultCameraMaxZoomDistance
                end)
            end

            local v5 = make("Attachment", {
                Parent = Root
            })

            p6.maid:GiveTask(function() -- line: 106
                -- upvalues: v5 (copy)
                v5:Destroy()
            end)
            p6.angularVelocity = make("AngularVelocity", {
                MaxTorque = 1e999,
                RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
                Attachment0 = v5,
                Parent = Root
            })
            p6.maid:GiveTask(function() -- line: 115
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
            p6.maid:GiveTask(function() -- line: 125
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
            p6.maid:GiveTask(function() -- line: 135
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
                volume = 0.2,
                category = AudioCategory.AMBIENCE,
                parent = SoundService
            })
            p6.heightGoal = Root.Position.Y

            local thrusterLoopAudioPlayer = p6.thrusterLoopAudioPlayer

            if thrusterLoopAudioPlayer ~= nil then
                thrusterLoopAudioPlayer:Stop()
            end

            p6.maid:GiveTask(RunService.Stepped:Connect(function(_, p9) -- line: 163
                -- upvalues: p6 (copy), p7 (copy), Root (copy), Workspace (copy), v2 (copy), PlaceUtil (copy), HOT_AIR_BALLOON_SPEED (copy), HOT_AIR_BALLOON_YAW_MULTIPLIER (copy)
                local _CFrame = Root.CFrame
                local CFramePosition = _CFrame.Position
                local v6 = _CFrame:VectorToObjectSpace(Root.AssemblyLinearVelocity)
                local v7, _, v8 = _CFrame:ToOrientation()
                local MoveVector = v2:GetMoveVector()
                local LookVector = _CFrame.LookVector
                local v9 = math.atan2(LookVector.Z, LookVector.X)
                local v10 = Root.AssemblyLinearVelocity * Vector3.new(1.5, 0, 1.5)
                local v11 = -math.sign(_CFrame:VectorToObjectSpace(v10).X)
                local v12 = v10.Magnitude * v11
                local _CFrame2 = CFrame
                local v13 = CFrame.new(-MoveVector.X, 0, 0)
                local v14 = _CFrame2.lookAt(CFramePosition, (_CFrame * v13).Position)
                local v15 = math.sin((os.clock())) * 0.3 + 0
                local v16 = if p6.holdingUp and not p6.holdingDown then 7
                    elseif not p6.holdingDown then 0
                    elseif p6.holdingUp then 0
                    else -6

                p6.heightGoal = if PlaceUtil.isGameServer() then math.clamp(p6.heightGoal + v16 * p9, -100, 300) else p6.heightGoal + v16 * p9

                local v19 = p6.levitationPid:Calculate(p9, p6.heightGoal + v15, CFramePosition.Y)
                local Z2 = v6.Z
                local v20 = p6.counterDriftPid:Calculate(p9, 0, Z2)
                local v21 = 4 * -MoveVector.Z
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

                local v31 = 4 * v27
                local v32 = p6.rollPid:Calculate(p9, v31, (math.deg(v7)))
                local v33 = -MoveVector.Z
                local v34 = -HOT_AIR_BALLOON_SPEED * 0.9
                local v35 = v34 + (HOT_AIR_BALLOON_SPEED - v34) * ((v33 - -0.9) / 1.9)
                local v36 = p6.movePid:Calculate(p9, v35, v12)
                local v37 = 0 + 0.4 * ((math.abs(v12) - 0) / (HOT_AIR_BALLOON_SPEED - 0))

                if p6.windAudioPlayer then
                    p6.windAudioPlayer.Volume = v37
                end

                if not p6.holdingUp or p6.holdingDown then
                    if not p6.holdingDown or p6.holdingDown then
                        p6.enginePowerScale -= p9 * 0.9
                    else
                        p6.enginePowerScale -= p9 * 0.97
                    end
                else
                    p6.enginePowerScale += p9 * 0.98
                end

                p6.enginePowerScale = math.clamp(p6.enginePowerScale, 0.95, 1)
                p6:setEnginePowerRatio(p6.enginePowerScale)

                if p7:GetAttribute("Dead") == true then
                    p6.worldSpaceForce.Force = Vector3.new(0, 0, 0)
                    p6.localSpaceForce.Force = Vector3.new(0, 0, 0)
                    p6.angularVelocity.AngularVelocity = Vector3.new(0, 0, 0)
                    p6.maid:DoCleaning()
                else
                    local AssemblyMass = Root.AssemblyMass
                    local v39 = math.clamp((Workspace:GetServerTimeNow() - p6.entryTime) / 1, 0, 1)

                    p6.worldSpaceForce.Force = Vector3.new(0, v19 * AssemblyMass * v39, 0)
                    p6.localSpaceForce.Force = Vector3.new(-v36 * AssemblyMass, 0, v20 * AssemblyMass)
                    p6.angularVelocity.AngularVelocity = Vector3.new(v32, v28 * HOT_AIR_BALLOON_YAW_MULTIPLIER, v22)
                end
            end))
            p6.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
                actionId = "balloon-up",
                action = "MoveMountUp",
                boundFunction = function(_, p11) -- boundFunction | line: 260
                    -- upvalues: p6 (copy), Root (copy), AudioManager (copy), GameSound (copy)
                    if p11 == Enum.UserInputState.Begin then
                        AudioManager:playAudio(GameSound.HOT_AIR_BALLOON_THRUSTER_START, {
                            volumeMultiplier = 0.8,
                            position = Root.Position
                        })
                        p6.holdingUp = true

                        local thrusterLoopAudioPlayer = p6.thrusterLoopAudioPlayer

                        if thrusterLoopAudioPlayer ~= nil then
                            thrusterLoopAudioPlayer = thrusterLoopAudioPlayer.IsPlaying
                        end

                        if not thrusterLoopAudioPlayer then
                            local thrusterLoopAudioPlayer = p6.thrusterLoopAudioPlayer

                            if thrusterLoopAudioPlayer ~= nil then
                                thrusterLoopAudioPlayer:Play()
                            end
                        end
                    elseif p11 == Enum.UserInputState.End or p11 == Enum.UserInputState.Cancel then
                        p6.holdingUp = false

                        local thrusterLoopAudioPlayer = p6.thrusterLoopAudioPlayer

                        if thrusterLoopAudioPlayer ~= nil then
                            thrusterLoopAudioPlayer = thrusterLoopAudioPlayer.IsPlaying
                        end

                        if thrusterLoopAudioPlayer then
                            local thrusterLoopAudioPlayer = p6.thrusterLoopAudioPlayer

                            if thrusterLoopAudioPlayer ~= nil then
                                thrusterLoopAudioPlayer:Stop()
                            end
                        end
                    end

                    return Enum.ContextActionResult.Sink
                end,
                priority = Enum.ContextActionPriority.High.Value
            }))

            local v45 = MountFlightControls.bindDownControls()

            p6.maid:GiveTask(v45.bindActionMaid)
            p6.maid:GiveTask(v45.shouldFlyDownRef.Changed:Connect(function(p12) -- line: 296
                -- upvalues: p6 (copy)
                p6.holdingDown = p12

                return p6.holdingDown
            end))
            p6.maid:GiveTask(ClientSyncEvents.MoveMountButtonChange:connect(function(p13) -- line: 300
                -- upvalues: p6 (copy), InputActionType (copy), MoveMountDirection (copy)
                local direction = p13.direction

                if direction == MoveMountDirection.UP then
                    p6.holdingUp = p13.inputActionType == InputActionType.PRESS
                elseif direction == MoveMountDirection.DOWN then
                    p6.holdingDown = p13.inputActionType == InputActionType.PRESS
                end
            end))

            local v47 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v47 then
                local v48 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src.createElement(HotAirBalloonUi, {
                        vehicleModel = p7
                    })
                }), v47)

                p6.maid:GiveTask(function() -- line: 325
                    -- upvalues: v48 (copy), src (copy)
                    src.unmount(v48)
                end)

                return
            end

            default.Warn("[HotAirBalloonPilot] Missing local PlayerGui for vehicle UI")
        end
    end

    return nil
end

function self.onDisable(p14) -- line: 329
    p14.maid:DoCleaning()

    local windAudioPlayer = p14.windAudioPlayer

    if windAudioPlayer ~= nil then
        windAudioPlayer:Destroy()
    end
end

return {
    HotAirBalloonPilot = self
}
