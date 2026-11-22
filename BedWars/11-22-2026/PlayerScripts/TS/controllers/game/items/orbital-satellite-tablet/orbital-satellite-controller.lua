-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConstantManager, AudioManager, WatchCharacter, WatchCollectionTag = out.ConstantManager, out.AudioManager, out.WatchCharacter, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, RunService, TweenService = services.Lighting, services.Players, services.RunService, services.TweenService
local UserInputService, Workspace = services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local FadeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "fade", "fade-util").FadeUtil
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "screen-shake", "screen-shake-util").ScreenShakeUtil
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local OrbitalSatelliteBalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "orbital-satellite", "orbital-satellite-balance").OrbitalSatelliteBalanceFile
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local draw = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "draw")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local v1 = ConstantManager.registerConstants(script, {
    Sensitivity = 0.001,
    ControllerDeltaMultiplier = 5,
    AngleLowerLimitY = 1.6,
    AngleUpperLimitY = 1.6,
    DampingRatio = 0.75,
    Frequency = 4,
    AimSendRate = 0.1,
    RingRotationSpeed = 1
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 50
        return "OrbitalSatelliteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 56
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 60
    -- upvalues: Maid (copy), KnitController (copy), default2 (copy), draw (copy)
    KnitController.constructor(p1)
    p1.Name = "OrbitalSatelliteController"
    p1.remotes = default2.Client:GetNamespace("OrbitalSatellite")
    p1.inSatellite = false
    p1.localSatelliteMaid = Maid.new()
    p1.debugRay = draw.ray(Ray.new())
end

function self.KnitStart(p2) -- line: 68
    -- upvalues: default (copy), WatchCollectionTag (copy), KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), OrbitalSatelliteBalanceFile (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StartConsuming:connect(function(p3) -- line: 70
        -- upvalues: p2 (copy), ItemType (copy)
        if p3.itemType == ItemType.ORBITAL_SATELLITE_TABLET and p2.inSatellite then
            p3:setCancelled(true)
        end
    end)
    WatchCollectionTag("OrbitalSatellite", function(p4) -- line: 77
        -- upvalues: p2 (copy), default (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), OrbitalSatelliteBalanceFile (copy)
        task.spawn(function() -- line: 78
            -- upvalues: p4 (copy), p2 (copy), default (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), OrbitalSatelliteBalanceFile (copy)
            if not p4:WaitForChild("Camera", 5) then
                default.Warn("OrbitalSatelliteController: \"Camera\" did not appear under " .. p4:GetFullName())

                return nil
            end

            task.spawn(function() -- line: 83
                -- upvalues: p4 (copy), p2 (copy)
                p2:hookSatellite(p4)
            end)

            if p4:GetAttribute("Owner") ~= Players.LocalPlayer.UserId then
                return nil
            end

            local v4 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = true,
                moveSpeedMultiplier = 0
            })

            p2.localSatelliteMaid:GiveTask(function() -- line: 95
                -- upvalues: v4 (copy)
                v4.Destroy()
            end)

            local v5 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.USE_TABLET, {
                looped = true
            })

            p2.localSatelliteMaid:GiveTask(function() -- line: 102
                -- upvalues: v5 (copy)
                if v5 ~= nil then
                    v5:Stop()
                end
            end)
            p2:enterSatelliteView(p4)
            task.delay(OrbitalSatelliteBalanceFile.LASER_CHARGE_DURATION, function() -- line: 109
                -- upvalues: p4 (copy), p2 (copy)
                p2:enableSatelliteControls(p4)
            end)

            local connection, Character

            connection = p4.Destroying:Connect(function() -- line: 114
                -- upvalues: connection (ref), Character (ref), p4 (copy), p2 (copy)
                p2:cleanup(p4)

                local connection2 = connection

                if connection2 ~= nil then
                    connection2:Disconnect()
                end

                local Character2 = Character

                if Character2 ~= nil then
                    Character2:Disconnect()
                end
            end)

            local Character2 = Players.LocalPlayer.Character

            if Character2 ~= nil then
                Character2 = Character2:FindFirstChildWhichIsA("Humanoid")
            end

            if Character2 ~= nil then
                Character2 = Character2.Died:Connect(function() -- line: 132
                    -- upvalues: connection (ref), Character (ref), p4 (copy), p2 (copy)
                    p2:cleanup(p4)

                    local connection2 = connection

                    if connection2 ~= nil then
                        connection2:Disconnect()
                    end

                    local Character2 = Character

                    if Character2 ~= nil then
                        Character2:Disconnect()
                    end
                end)
            end

            Character = Character2

            local v6 = OrbitalSatelliteBalanceFile.LASER_CHARGE_DURATION + OrbitalSatelliteBalanceFile.LASER_DURATION

            task.delay(v6 - 1.2, function() -- line: 147
                -- upvalues: p4 (copy), p2 (copy)
                p2:deactivateLaser(p4)
                task.delay(1, function() -- line: 149
                    -- upvalues: p4 (copy), p2 (copy)
                    p2.localSatelliteMaid:DoCleaning()
                    p4:Destroy()
                end)
            end)
        end)
    end)
end

function self.hookSatellite(p5, p6) -- line: 157
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Maid (copy), Players (copy), RunService (copy), TweenService (copy), ScreenShakeUtil (copy), GameSound (copy)
    local v7 = Maid.new()
    local v8 = true

    p6:WaitForChild("Crystal", 1)
    v7:GiveTask(p6.AncestryChanged:Connect(function() -- line: 161
        -- upvalues: p6 (copy), v7 (copy), v8 (ref)
        if not p6.Parent then
            v8 = false
            v7:DoCleaning()
        end
    end))

    local n1 = 0

    v7:GiveTask(RunService.Heartbeat:Connect(function(p7) -- line: 170
        -- upvalues: p6 (copy), n1 (ref)
        n1 += p7

        local v10 = p6.Star.OuterMetalRing.Motor6D.C0 * CFrame.Angles(0, p7 * 1.5, 0)

        p6.Star.OuterMetalRing.Motor6D.C0 = v10

        local v11 = p6.Star.InnerMetalRing.Motor6D.C0 * CFrame.Angles(p7 * 2, 0, 0)

        p6.Star.InnerMetalRing.Motor6D.C0 = v11

        local C0 = p6.Star.Aura.Motor6D.C0
        local v12 = CFrame.Angles(0, p7 * -7, 0)

        p6.Star.Aura.Motor6D.C0 = C0 * v12

        local C0_2 = p6.Star.Aura2.Motor6D.C0
        local v13 = CFrame.Angles(0, p7 * 7, 0)

        p6.Star.Aura2.Motor6D.C0 = C0_2 * v13
    end))

    if p6:GetAttribute("Owner") ~= Players.LocalPlayer.UserId then
        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        local v14 = false
        local v15
        local v16 = KnitClient2.Controllers.MapController:getCFrame("center"):expect()

        if v16 ~= nil then
            v16 = v16.Position
        end

        if v16 == nil then
            v16 = Character:GetPivot().Position
        end

        local function v17() -- line: 204
            -- upvalues: p6 (copy), v16 (ref)
            local AngleX = p6:GetAttribute("AngleX")
            local AngleY = p6:GetAttribute("AngleY")

            if AngleX == nil or AngleY == nil then
                return nil
            end

            local Rotate = p6:FindFirstChild("Rotate")

            if not (if Rotate == nil then Rotate else Rotate:IsA("BasePart")) then
                return nil
            end

            local v18 = CFrame.new(Rotate.Position, v16)
            local v19 = CFrame.Angles(0, math.rad(AngleX), 0)
            local v20 = CFrame.Angles(math.rad(AngleY), 0, 0)

            Rotate.CFrame = v18 * v19 * v20
        end

        v7:GiveTask(p6:GetAttributeChangedSignal("AngleX"):Connect(v17))
        v7:GiveTask(p6:GetAttributeChangedSignal("AngleY"):Connect(v17))

        local n2 = 0

        p5.localSatelliteMaid:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 228
            -- upvalues: p6 (copy), v14 (ref), v15 (ref), n2 (ref), AudioManager (copy), Players (copy), ScreenShakeUtil (copy), GameSound (copy)
            if p6 == nil then
                return nil
            end

            if not (time() > n2) then
                return
            end

            n2 = time() + 0.5

            local Rotate = p6:FindFirstChild("Rotate")
            local Laser = p6:FindFirstChild("Laser")
            local v21 = not (if Rotate == nil then Rotate else Rotate:IsA("BasePart"))

            if not v21 then
                v21 = not (if Laser == nil then Laser else Laser:IsA("BasePart"))
            end

            if v21 then
                return nil
            end

            local CFramePosition = Rotate.CFrame.Position
            local CFramePosition2 = Laser.CFrame.Position
            local CFramePosition3 = Rotate.CFrame.Position
            local Unit = Ray.new(CFramePosition, CFramePosition2 - CFramePosition3).Unit
            local Character = Players.LocalPlayer.Character

            if Character then
                local v22 = Unit:ClosestPoint(Character:GetPivot().Position)

                if (Character:GetPivot().Position - v22).Magnitude < 30 then
                    if not v14 then
                        if v15 then
                            v15:Play()
                        else
                            v15 = AudioManager:playAudioPlayer(GameSound.ORB_SAT_LASER_IMPACT_LOOP, {
                                looped = true,
                                position = v22
                            })
                        end

                        v14 = true
                    end

                    local Position = Character:GetPivot().Position

                    ScreenShakeUtil.shake(v22, (v22 - Position).Unit, {
                        magnitude = 1,
                        duration = 0.5
                    })
                else
                    local v23 = v15

                    if v23 ~= nil then
                        v23:Stop()
                    end

                    v14 = false
                end
            end
        end))
    end

    AudioManager:playAudio(GameSound.ORB_SAT_LASER_CHARGE)

    local Crystal = p6:FindFirstChild("Crystal")

    if Crystal ~= nil then
        Crystal = Crystal:FindFirstChild("ChargeEffect")
    end

    if Crystal ~= nil then
        local Children = Crystal:GetChildren()

        local function v24(p9) -- line: 337
            if p9:IsA("ParticleEmitter") then
                p9.Enabled = true
            end
        end

        for v25, v26 in Children do
            local _ = v25 - 1

            if v26:IsA("ParticleEmitter") then
                v26.Enabled = true
            end
        end
    end

    task.wait(2)

    if Crystal ~= nil then
        local Children = Crystal:GetChildren()

        local function v27(p10) -- line: 350
            if p10:IsA("ParticleEmitter") then
                p10.Enabled = false
            end
        end

        for v28, v29 in Children do
            local _ = v28 - 1

            if v29:IsA("ParticleEmitter") then
                v29.Enabled = false
            end
        end
    end

    local v30 = AudioManager:playAudio(GameSound.ORB_SAT_LASER_FIRE_LOOP)

    p5.localSatelliteMaid:GiveTask(function() -- line: 363
        -- upvalues: v30 (copy)
        if v30 ~= nil then
            v30:Stop()
        end

        if v30 ~= nil then
            v30:Destroy()
        end
    end)
    task.delay(1, function() -- line: 373
        -- upvalues: p5 (copy), p6 (copy), v8 (ref), AudioManager (copy), KnitClient2 (copy), TweenService (copy), GameSound (copy)
        if not (p6 and v8) then
            return nil
        end

        local Camera = p6:FindFirstChild("Camera")
        local Crystal = p6:FindFirstChild("Crystal")
        local Laser = p6:FindFirstChild("Laser")
        local v31 = if Laser == nil then Laser else Laser:FindFirstChild("Beam")
        local ImpactEffect = p6:FindFirstChild("ImpactEffect")

        if (if Camera == nil then Camera else Camera:IsA("BasePart")) and (if Crystal == nil then Crystal else Crystal:IsA("BasePart")) then
            KnitClient2.Controllers.ScreenShakeController:shake(Crystal.Position, Crystal.Position - Camera.Position, {
                magnitude = 2,
                duration = 0.46
            })
        end

        if v31 ~= nil then
            local Children = v31:GetChildren()

            local function v32(p11) -- line: 411
                if p11:IsA("Beam") then
                    p11.Enabled = true
                end
            end

            for v33, v34 in Children do
                local _ = v33 - 1

                if v34:IsA("Beam") then
                    v34.Enabled = true
                end
            end
        end

        if ImpactEffect ~= nil then
            local Children = ImpactEffect:GetChildren()

            local function v35(p12) -- line: 423
                if p12:IsA("ParticleEmitter") then
                    p12.Enabled = true
                end
            end

            for v36, v37 in Children do
                local _ = v36 - 1

                if v37:IsA("ParticleEmitter") then
                    v37.Enabled = true
                end
            end
        end

        if ImpactEffect then
            local v38 = AudioManager:playAudio(GameSound.ORB_SAT_LASER_IMPACT_LOOP, {
                parent = ImpactEffect
            })

            p5.localSatelliteMaid:GiveTask(function() -- line: 436
                -- upvalues: v38 (copy)
                if v38 ~= nil then
                    v38:Stop()
                end

                if v38 ~= nil then
                    v38:Destroy()
                end
            end)
        end

        if if Laser == nil then Laser else Laser:IsA("BasePart") then
            TweenService:Create(Laser, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {
                Size = Vector3.new(600, Laser.Size.Y, Laser.Size.Z)
            }):Play()

            local Motor6D = Laser:FindFirstChild("Motor6D")

            if if Motor6D == nil then Motor6D else Motor6D:IsA("Motor6D") then
                TweenService:Create(Motor6D, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {
                    C1 = Motor6D.C1 * CFrame.new(-300, 0, 0)
                }):Play()
            end
        end

        task.delay(0.6, function() -- line: 471
            -- upvalues: p5 (copy), p6 (copy), v8 (ref), AudioManager (copy), KnitClient2 (copy), GameSound (copy)
            if not (p6 and v8) then
                return nil
            end

            local v41 = AudioManager:playAudio(GameSound.ORB_SAT_LASER_AMBIENT_LOOP, {
                looped = true
            })

            p5.localSatelliteMaid:GiveTask(function() -- line: 478
                -- upvalues: v41 (copy)
                if v41 ~= nil then
                    v41:Stop()
                end

                if v41 ~= nil then
                    v41:Destroy()
                end
            end)

            local Camera = p6:FindFirstChild("Camera")
            local Crystal = p6:FindFirstChild("Crystal")

            if (if Camera == nil then Camera else Camera:IsA("BasePart")) and (if Crystal == nil then Crystal else Crystal:IsA("BasePart")) then
                KnitClient2.Controllers.ScreenShakeController:shake(Crystal.Position, Crystal.Position - Camera.Position, {
                    magnitude = 0.6,
                    duration = 10
                })
            end
        end)
    end)
end

function self.enterSatelliteView(p13, p14) -- line: 515
    -- upvalues: AudioManager (copy), WatchCharacter (copy), make (copy), Lighting (copy), Players (copy), TweenService (copy), Workspace (copy), FadeUtil (copy), GameSound (copy), Theme (copy), images (copy)
    if p13.inSatellite then
        return nil
    end

    local Camera = p14:FindFirstChild("Camera")

    if not (if Camera == nil then Camera else Camera:IsA("BasePart")) then
        return nil
    end

    p13.inSatellite = true
    p13.localSatelliteMaid:DoCleaning()

    local v42 = AudioManager:playAudio(GameSound.ORB_SAT_ACTIVATE)
    local v43 = make("DepthOfFieldEffect", {
        Name = "SatelliteDepthOfField",
        InFocusRadius = 50,
        FocusDistance = 200,
        FarIntensity = 0.5,
        NearIntensity = 0,
        Parent = Lighting
    })

    p13.localSatelliteMaid:GiveTask(function() -- line: 539
        -- upvalues: v42 (copy), v43 (copy)
        v43:Destroy()

        if v42 ~= nil then
            v42:Stop()
        end

        if v42 ~= nil then
            v42:Destroy()
        end
    end)

    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local CameraType, FieldOfView = CurrentCamera.CameraType, CurrentCamera.FieldOfView

    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    CurrentCamera.FieldOfView = 90
    FadeUtil:fade(0.12, 0.12, 0.7)
    TweenService:Create(CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        CFrame = Camera.CFrame
    }):Play()
    p13.localSatelliteMaid:GiveTask(WatchCharacter(function(p15, p16, p17) -- line: 565
        -- upvalues: p13 (copy), make (copy), Players (copy), Theme (copy), images (copy)
        if p15.Team == Players.LocalPlayer.Team then
            return nil
        end

        local v44 = make("BillboardGui", {
            StudsOffset = Vector3.new(0, 7, 0),
            AlwaysOnTop = true,
            Parent = p16.PrimaryPart,
            Size = UDim2.fromOffset(40, 40),
            Children = {
                make("ImageLabel", {
                    BackgroundTransparency = 1,
                    ImageTransparency = 0,
                    Image = images.ui.hud.world_indicator_icon,
                    Size = UDim2.fromScale(1, 1),
                    ScaleType = Enum.ScaleType.Fit,
                    ImageColor3 = Theme.mcRed
                })
            }
        })

        p17:GiveTask(v44)
        p13.localSatelliteMaid:GiveTask(function() -- line: 584
            -- upvalues: v44 (copy)
            v44:Destroy()
        end)
    end))
    p13.localSatelliteMaid:GiveTask(function() -- line: 589
        -- upvalues: CurrentCamera (copy), CameraType (copy), FieldOfView (copy), FadeUtil (copy)
        FadeUtil:fade(0.12, 0.12, 0.7)
        CurrentCamera.CameraType = CameraType
        CurrentCamera.FieldOfView = FieldOfView
    end)
end

function self.enableSatelliteControls(p18, p19) -- line: 595
    -- upvalues: KnitClient2 (copy), src2 (copy), Players (copy), RunService (copy), UserInputService (copy), Workspace (copy), v1 (copy)
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    local n3 = 0
    local n4 = 0
    local n5 = 0
    local MouseBehavior = UserInputService.MouseBehavior
    local v45 = src2.GroupMotor.new({
        x = 0,
        y = 0
    })
    local v46 = KnitClient2.Controllers.MapController:getCFrame("center"):expect()

    if v46 ~= nil then
        v46 = v46.Position
    end

    if v46 == nil then
        v46 = Character:GetPivot().Position
    end

    local v47 = v45:onStep(function(p20) -- line: 618
        -- upvalues: p19 (copy), v46 (ref)
        local Rotate = p19:FindFirstChild("Rotate")

        if not (if Rotate == nil then Rotate else Rotate:IsA("BasePart")) then
            return nil
        end

        local v48 = CFrame.new(Rotate.Position, v46)
        local v49 = CFrame.Angles(0, p20.x, 0)
        local v50 = CFrame.Angles(p20.y, 0, 0)

        Rotate.CFrame = v48 * v49 * v50
    end)

    p18.localSatelliteMaid:GiveTask(function() -- line: 632
        -- upvalues: v47 (copy)
        v47:disconnect()
    end)

    local v51 = "satellite_" .. tostring(Players.LocalPlayer.UserId)

    p18.localSatelliteMaid:GiveTask(function() -- line: 637
        -- upvalues: MouseBehavior (copy), v51 (copy), RunService (copy), UserInputService (copy)
        RunService:UnbindFromRenderStep(v51)
        UserInputService.MouseBehavior = MouseBehavior
        UserInputService.MouseIconEnabled = true
    end)
    RunService:BindToRenderStep(v51, Enum.RenderPriority.Camera.Value + 2, function() -- line: 642
        -- upvalues: p18 (copy), p19 (copy), n3 (ref), n4 (ref), n5 (ref), v45 (copy), src2 (copy), UserInputService (copy), Workspace (copy), v1 (copy)
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        UserInputService.MouseIconEnabled = false

        local MouseDelta = UserInputService:GetMouseDelta()

        n4 -= MouseDelta.X * v1.Sensitivity

        local v55 = n5

        n5 = math.clamp(v55 - MouseDelta.Y * v1.Sensitivity, -v1.AngleLowerLimitY, v1.AngleUpperLimitY)
        v45:setGoal({
            x = src2.Spring.new(n4, {
                dampingRatio = v1.DampingRatio,
                frequency = v1.Frequency
            }),
            y = src2.Spring.new(n5, {
                dampingRatio = v1.DampingRatio,
                frequency = v1.Frequency
            })
        })

        local CurrentCamera = Workspace.CurrentCamera
        local Camera = p19:FindFirstChild("Camera")

        if CurrentCamera and (if Camera == nil then Camera else Camera:IsA("BasePart")) then
            CurrentCamera.CFrame = Camera.CFrame
        end

        if not (time() > n3) then
            return
        end

        n3 = time() + v1.AimSendRate
        p18.remotes:Get("AimSatellite"):SendToServer({
            angleX = math.deg(n4 % 6.283185307179586),
            angleY = math.deg(n5)
        })
    end)
end

function self.deactivateLaser(_, p22) -- line: 684
    -- upvalues: AudioManager (copy), TweenService (copy), GameSound (copy)
    local Laser = p22:FindFirstChild("Laser")

    if not (if Laser == nil then Laser else Laser:IsA("BasePart")) then
        return nil
    end

    local X = Laser.Size.X

    AudioManager:playAudio(GameSound.ORB_SAT_LASER_POWER_DOWN)
    TweenService:Create(Laser, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
        Size = Vector3.new(0, Laser.Size.Y, Laser.Size.Z)
    }):Play()

    local Motor6D = Laser:FindFirstChild("Motor6D")

    if not (if Motor6D == nil then Motor6D else Motor6D:IsA("Motor6D")) then
        return
    end

    TweenService:Create(Motor6D, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
        C1 = Motor6D.C1 * CFrame.new(-X / 2, 0, 0)
    }):Play()
end

function self.cleanup(p23, p24) -- line: 714
    p23.inSatellite = false
    p23.localSatelliteMaid:DoCleaning()
    p23.remotes:Get("ExitSatellite"):SendToServer(p24)
end

KnitClient.CreateController(self.new())

return nil
