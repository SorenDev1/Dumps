-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AudioCategory, DeviceUtil, MathExtras = out.AudioManager, out.AudioCategory, out.DeviceUtil, out.MathExtras
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, SoundService, Workspace = services.Players, services.RunService, services.SoundService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "movement", "event", "move-mount-event")
local InputActionType, MoveMountDirection = v1.InputActionType, v1.MoveMountDirection
local MoveMountUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "movement", "move-mount-ui").MoveMountUI
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "player-control-module")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local pid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "pid")
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local MountFlightControls = RuntimeLib.import(script, script.Parent.Parent.Parent, "mount", "mount-flight-controls").MountFlightControls
local VehicleClient = RuntimeLib.import(script, script.Parent.Parent, "vehicle-client").VehicleClient
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "SleighPilot"
    end,
    __index = VehicleClient
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 47
    -- upvalues: default (copy), AudioManager (copy), AudioCategory (copy), DeviceUtil (copy), MathExtras (copy), KnitClient (copy), Maid (copy), make (copy), src (copy), Players (copy), RunService (copy), SoundService (copy), Workspace (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), MoveMountUI (copy), v2 (copy), GameSound (copy), pid (copy), PlaceUtil (copy), MountFlightControls (copy), VehicleClient (copy)
    VehicleClient.constructor(p1, p2)
    p1.maid = Maid.new()
    p1.pitchPid = pid.new(-5, 5, 0.04, 0, 0.03)
    p1.yawPid = pid.new(-10, 10, 0.009, 0, 0)
    p1.rollPid = pid.new(-10, 10, 0.07, 0, 0)
    p1.counterDriftPid = pid.new(-50, 50, 25, 0, 1)
    p1.levitationPid = pid.new(-400, 400, 20, 30, 0)
    p1.movePid = pid.new(-30, 30, 4, 0.5, 0)
    p1.heightGoal = 0
    p1.holdingUp = false
    p1.holdingDown = false
    p1.entryTime = Workspace:GetServerTimeNow()
    p1.enginePowerScale = 0.6
    p1.maid = Maid.new()

    local Character = Players.LocalPlayer.Character

    if Character and Character:FindFirstChild("Humanoid") then
        local Root = p2:FindFirstChild("Root")

        if Root then
            if Workspace.CurrentCamera then
                Workspace.CurrentCamera.CameraSubject = Root
                Players.LocalPlayer.CameraMaxZoomDistance = 20
                Players.LocalPlayer.CameraMinZoomDistance = 20
                p1.maid:GiveTask(function() -- line: 78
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

            p1.maid:GiveTask(function() -- line: 92
                -- upvalues: v5 (copy)
                v5:Destroy()
            end)
            p1.angularVelocity = make("AngularVelocity", {
                MaxTorque = 1e999,
                RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
                Attachment0 = v5,
                Parent = Root
            })
            p1.maid:GiveTask(function() -- line: 101
                -- upvalues: p1 (copy)
                p1.angularVelocity:Destroy()
            end)
            p1.worldSpaceForce = make("VectorForce", {
                Name = "WorldSpaceForce",
                ApplyAtCenterOfMass = true,
                RelativeTo = Enum.ActuatorRelativeTo.World,
                Attachment0 = v5,
                Parent = p2
            })
            p1.maid:GiveTask(function() -- line: 111
                -- upvalues: p1 (copy)
                p1.worldSpaceForce:Destroy()
            end)
            p1.localSpaceForce = make("VectorForce", {
                Name = "LocalSpaceForce",
                ApplyAtCenterOfMass = true,
                RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
                Attachment0 = v5,
                Parent = Root
            })
            p1.maid:GiveTask(function() -- line: 121
                -- upvalues: p1 (copy)
                p1.localSpaceForce:Destroy()
            end)
            p1.levitationPid:Debug("LevitationPID", Workspace)
            p1.counterDriftPid:Debug("CounterDriftPID", Workspace)
            p1.pitchPid:Debug("PitchPID", Workspace)
            p1.rollPid:Debug("RollPID", Workspace)
            p1.movePid:Debug("MovePID", Workspace)
            p1.yawPid:Debug("YawPID", Workspace)
            p1.maid:GiveTask(p1.levitationPid)
            p1.maid:GiveTask(p1.counterDriftPid)
            p1.maid:GiveTask(p1.pitchPid)
            p1.maid:GiveTask(p1.rollPid)
            p1.maid:GiveTask(p1.movePid)
            p1.maid:GiveTask(p1.yawPid)
            p1.windAudioPlayer = AudioManager:createAudioPlayer("rbxassetid://" .. tostring(7910583431), {
                name = "WindSound",
                looping = true,
                play = true,
                volume = 0.25,
                category = AudioCategory.AMBIENCE,
                parent = SoundService
            })
            p1.jingleBellAudioPlayer = AudioManager:createAudioPlayer(GameSound.JINGLE_BELLS, {
                name = "JingleBellSound",
                looping = true,
                play = true,
                volume = 0.25,
                parent = SoundService
            })
            p1.heightGoal = Root.Position.Y
            p1.maid:GiveTask(RunService.Stepped:Connect(function(_, p4) -- line: 152
                -- upvalues: p1 (copy), p2 (copy), Root (copy), MathExtras (copy), Workspace (copy), v2 (copy), PlaceUtil (copy)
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
                local v16 = if p1.holdingUp and not p1.holdingDown then 10
                    elseif not p1.holdingDown then 0
                    elseif p1.holdingUp then 0
                    else -9

                p1.heightGoal = if PlaceUtil.isGameServer() then math.clamp(p1.heightGoal + v16 * p4, -50, 200) else p1.heightGoal + v16 * p4

                local v19 = p1.levitationPid:Calculate(p4, p1.heightGoal + v15, CFramePosition.Y)
                local Z2 = v6.Z
                local v20 = p1.counterDriftPid:Calculate(p4, 0, Z2)
                local v21 = 15 * -MoveVector.Z
                local v22 = p1.pitchPid:Calculate(p4, v21, (math.deg(v8)))
                local v26 = math.acos((LookVector:Dot(v14.LookVector))) * -math.round((math.clamp(LookVector:Cross(v14.LookVector).Y, -1, 1)))

                if v26 ~= v26 then
                    v26 = 0
                end

                local v27, v28

                if MoveVector.Magnitude > 0.05 then
                    local v30 = math.deg(v9 + v26)
                    local yawPid = p1.yawPid

                    if not (math.abs(MoveVector.X) > 0.1) then
                        v30 = math.deg(v9)
                    end

                    v28 = yawPid:Calculate(p4, v30, (math.deg(v9)))
                    v27 = MathExtras:rangeMap(v26, { -3.141592653589793, 3.141592653589793 }, { -1, 1 })
                else
                    v28 = 0
                    v27 = 0
                end

                local v31 = 25 * v27
                local v32 = p1.rollPid:Calculate(p4, v31, (math.deg(v7)))
                local v33 = MathExtras:rangeMap(-MoveVector.Z, { -0.9, 1 }, { -36, 40 })
                local v34 = p1.movePid:Calculate(p4, v33, v12)

                if p1.windAudioPlayer then
                    local v35 = MathExtras:rangeMap(math.abs(v12), { 0, 40 }, { 0, 0.5 })

                    p1.windAudioPlayer.Volume = v35
                end

                if p1.jingleBellAudioPlayer then
                    local v36 = MathExtras:rangeMap(math.abs(v12), { 0, 40 }, { 0, 0.25 })

                    p1.jingleBellAudioPlayer.Volume = v36
                end

                if not p1.holdingUp or p1.holdingDown then
                    if not p1.holdingDown or p1.holdingDown then
                    end

                    p1.enginePowerScale -= p4 * 0.3
                else
                    p1.enginePowerScale += p4 * 0.4
                end

                p1.enginePowerScale = math.clamp(p1.enginePowerScale, 0.6, 1)
                p1:setEnginePowerRatio(p1.enginePowerScale)

                if p2:GetAttribute("Dead") == true then
                    p1.worldSpaceForce.Force = Vector3.new(0, 0, 0)
                    p1.localSpaceForce.Force = Vector3.new(0, 0, 0)
                    p1.angularVelocity.AngularVelocity = Vector3.new(0, 0, 0)
                else
                    local AssemblyMass = Root.AssemblyMass
                    local v38 = math.clamp((Workspace:GetServerTimeNow() - p1.entryTime) / 1, 0, 1)

                    p1.worldSpaceForce.Force = Vector3.new(0, v19 * AssemblyMass * v38, 0)
                    p1.localSpaceForce.Force = Vector3.new(-v34 * AssemblyMass, 0, v20 * AssemblyMass)
                    p1.angularVelocity.AngularVelocity = Vector3.new(v32, v28, v22)
                end
            end))

            local v42 = MountFlightControls.bindUpDownControls()

            p1.maid:GiveTask(v42.bindActionMaid)
            p1.maid:GiveTask(v42.shouldFlyUpRef.Changed:Connect(function(p5) -- line: 251
                -- upvalues: p1 (copy)
                p1.holdingUp = p5

                return p1.holdingUp
            end))
            p1.maid:GiveTask(v42.shouldFlyDownRef.Changed:Connect(function(p6) -- line: 255
                -- upvalues: p1 (copy)
                p1.holdingDown = p6

                return p1.holdingDown
            end))
            p1.maid:GiveTask(ClientSyncEvents.MoveMountButtonChange:connect(function(p7) -- line: 259
                -- upvalues: p1 (copy), InputActionType (copy), MoveMountDirection (copy)
                local direction = p7.direction

                if direction == MoveMountDirection.UP then
                    p1.holdingUp = p7.inputActionType == InputActionType.PRESS
                elseif direction == MoveMountDirection.DOWN then
                    p1.holdingDown = p7.inputActionType == InputActionType.PRESS
                end
            end))

            if DeviceUtil.isMobileControls() then
                KnitClient.Controllers.MobileUiController:toggleMountMovementControls(true)
                p1.maid:GiveTask(function() -- line: 274
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.MobileUiController:toggleMountMovementControls(false)
                end)

                return
            end

            local v44 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v44 then
                local v45 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, { src.createElement(MoveMountUI) }), v44)

                p1.maid:GiveTask(function() -- line: 288
                    -- upvalues: v45 (copy), src (copy)
                    src.unmount(v45)
                end)

                return
            end

            default.Warn("[SleighPilot] Missing local PlayerGui for vehicle UI")
        end
    end

    return nil
end

function self.onDisable(p8) -- line: 293
    p8.maid:DoCleaning()

    local hoverAudioPlayer = p8.hoverAudioPlayer

    if hoverAudioPlayer ~= nil then
        hoverAudioPlayer:Destroy()
    end

    local windAudioPlayer = p8.windAudioPlayer

    if windAudioPlayer ~= nil then
        windAudioPlayer:Destroy()
    end

    local jingleBellAudioPlayer = p8.jingleBellAudioPlayer

    if jingleBellAudioPlayer ~= nil then
        jingleBellAudioPlayer:Destroy()
    end
end

return {
    SleighPilot = self
}
