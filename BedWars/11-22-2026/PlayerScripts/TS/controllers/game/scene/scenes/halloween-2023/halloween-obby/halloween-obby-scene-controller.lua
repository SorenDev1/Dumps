-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag, WatchPlayerCharacter = out.AudioManager, out.WatchCollectionTag, out.WatchPlayerCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, ReplicatedStorage, RunService = services.Lighting, services.Players, services.ReplicatedStorage, services.RunService
local SoundService, TweenService, Workspace = services.SoundService, services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local ProdAnimations = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "definitions", "prod-animations").ProdAnimations
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BaseSceneController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "base-scene-controller").BaseSceneController
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "HalloweenObbySceneController"
    end,
    __index = BaseSceneController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: Maid (copy), default2 (copy), SceneKey (copy), BaseSceneController (copy)
    BaseSceneController.constructor(p1, SceneKey.HALLOWEEN_OBBY)
    p1.Name = "HalloweenObbyScene"
    p1.remotes = default2.Client:GetNamespace("HalloweenObby")
    p1.sceneMaid = Maid.new()
    p1.sceneLightingMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 54
    -- upvalues: BaseSceneController (copy)
    BaseSceneController.KnitStart(p2)
end

function self.onSceneLoadingScreenStart(p3) -- line: 57
    -- upvalues: WatchPlayerCharacter (copy), KnitClient (copy), make (copy), Players (copy), Workspace (copy), AnimationType (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = { AnimationType.CLIMB_ROPE },
        sounds = {
            GameSound.GATE_OPENING,
            GameSound.ROLLING_BOULDER_LOOP
        }
    })
    p3:setupLighting()
    p3:setupAmbienceAudio()
    p3.sceneMaid:GiveTask(WatchPlayerCharacter(Players.LocalPlayer, function(_) -- line: 64
        -- upvalues: p3 (copy), make (copy), Workspace (copy)
        local CurrentCamera = Workspace.CurrentCamera

        p3.sceneMaid:GiveTask(make("DepthOfFieldEffect", {
            Name = "HalloweenObbyDepthOfField",
            InFocusRadius = 80,
            Parent = CurrentCamera
        }))
    end))
end

function self.onSceneStart(p5) -- line: 73
    p5:setupEntryGate()
    p5:setupFallingObjects()
    p5:setupBridgeTest()
    p5:setupRollingObjects()
    p5:setupWinArea()
end

function self.onSceneShutdown(p6) -- line: 85
    p6:cleanupLighting()
    p6.sceneMaid:DoCleaning()
end

function self.setupAmbienceAudio(p7) -- line: 89
    -- upvalues: AudioManager (copy), KnitClient2 (copy), SoundService (copy), GameSound (copy)
    local AmbientReverb = SoundService.AmbientReverb

    SoundService.AmbientReverb = Enum.ReverbType.Cave
    p7.sceneMaid:GiveTask(function() -- line: 92
        -- upvalues: AmbientReverb (copy), SoundService (copy)
        SoundService.AmbientReverb = AmbientReverb
    end)
    p7.sceneMaid:GiveTask(KnitClient2.Controllers.FootstepsController.footstepModifier:addModifier({
        soundConfig = {
            walk = {
                GameSound.FOOTSTEP_CAVES_1,
                GameSound.FOOTSTEP_CAVES_2,
                GameSound.FOOTSTEP_CAVES_3,
                GameSound.FOOTSTEP_CAVES_4
            },
            run = {
                GameSound.FOOTSTEP_CAVES_1,
                GameSound.FOOTSTEP_CAVES_2,
                GameSound.FOOTSTEP_CAVES_3,
                GameSound.FOOTSTEP_CAVES_4
            }
        }
    }))

    local v3 = AudioManager:playAudio(GameSound.CAVE_AMBIENCE, {
        looped = true
    })

    p7.sceneMaid:GiveTask(function() -- line: 105
        -- upvalues: v3 (copy)
        if v3 ~= nil then
            v3:Stop()
        end

        if v3 ~= nil then
            v3:Destroy()
        end
    end)
end

function self.animateGateOpen(_, p9, p10) -- line: 116
    -- upvalues: AudioManager (copy), TweenService (copy), GameSound (copy)
    local GateLeft = p9:FindFirstChild("GateLeft")

    if GateLeft ~= nil then
        GateLeft = GateLeft.PrimaryPart
    end

    local GateRight = p9:FindFirstChild("GateRight")

    if GateRight ~= nil then
        GateRight = GateRight.PrimaryPart
    end

    AudioManager:playAudio(GameSound.GATE_OPENING)

    if GateLeft then
        local v4 = if p10 == nil then 2 else p10

        TweenService:Create(GateLeft, TweenInfo.new(v4), {
            CFrame = GateLeft.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
        }):Play()
    end

    if not GateRight then
        return
    end

    local v6 = if p10 == nil then 2 else p10

    TweenService:Create(GateRight, TweenInfo.new(v6), {
        CFrame = GateRight.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
    }):Play()
end

function self.setupLighting(p11) -- line: 157
    -- upvalues: KnitClient2 (copy), make (copy), Lighting (copy), images (copy)
    p11.sceneLightingMaid:GiveTask(KnitClient2.Controllers.LightingController.lightingModifier:addModifier(20, {
        Brightness = 15,
        EnvironmentDiffuseScale = 0,
        EnvironmentSpecularScale = 1,
        GlobalShadows = true,
        ShadowSoftness = 0.43,
        TimeOfDay = "00:00:00",
        GeographicLatitude = 223,
        ExposureCompensation = 0,
        ClockTime = 0,
        Ambient = Color3.fromRGB(31, 30, 44),
        ColorShift_Bottom = Color3.fromRGB(255, 255, 255),
        ColorShift_Top = Color3.fromRGB(69, 78, 255),
        OutdoorAmbient = Color3.fromRGB(40, 46, 54)
    }))
    p11.sceneLightingMaid:GiveTask(KnitClient2.Controllers.LightingController.atmosphereModifier:addModifier(20, {
        Density = 0.365,
        Offset = 0.284,
        Glare = 5.85,
        Haze = 0.75,
        Color = Color3.fromRGB(141, 141, 199),
        Decay = Color3.fromRGB(76, 82, 136)
    }))
    p11.sceneLightingMaid:GiveTask(KnitClient2.Controllers.LightingController.skyModifier:addModifier(20, {
        StarCount = 0,
        MoonTextureId = "rbxasset://sky/moon.jpg",
        CelestialBodiesShown = false,
        SunTextureId = "",
        SunAngularSize = 21,
        MoonAngularSize = 11,
        SkyboxUp = images.environments.skyboxes.skybox_up_4,
        SkyboxBk = images.environments.skyboxes.skybox_bk_3,
        SkyboxDn = images.environments.skyboxes.skybox_dn_3,
        SkyboxLf = images.environments.skyboxes.skybox_lf_2,
        SkyboxFt = images.environments.skyboxes.skybox_ft_2,
        SkyboxRt = images.environments.skyboxes.skybox_rt_2
    }))
    p11.sceneLightingMaid:GiveTask(KnitClient2.Controllers.LightingController.colorCorrectionModifier:addModifier(20, {
        Brightness = 0.05,
        Contrast = 0.01,
        Saturation = 0.2,
        TintColor = Color3.fromRGB(255, 255, 255)
    }))
    make("BloomEffect", {
        Enabled = true,
        Intensity = 1,
        Size = 31,
        Threshold = 1.894,
        Parent = Lighting
    })
    p11.sceneLightingMaid:GiveTask(function() -- line: 212
    end)
end

function self.cleanupLighting(p12) -- line: 216
    p12.sceneLightingMaid:DoCleaning()
end

function self.setupFallingObjects(p13) -- line: 219
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), SharedSyncEvents (copy), GameSound (copy), EffectUtil (copy)
    local v8 = SharedSyncEvents.ProjectileHit:connect(function(p14) -- line: 220
        -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        if p14:isCancelled() then
            return nil
        end

        local hitCFrame = p14.hitData.hitCFrame

        if p14.projectileType ~= "halloween_obby_falling_object" then
            return nil
        end

        AudioManager:playAudio(GameSound.STOMPER_HIT, {
            position = hitCFrame.Position
        })

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = (Character:GetPrimaryPartCFrame().Position - hitCFrame.Position).Magnitude
        end

        if Character ~= 0 and Character == Character then
            Character = Character and Character < 20
        end

        if Character ~= 0 and Character == Character and Character then
            KnitClient2.Controllers.ScreenShakeController:shake(hitCFrame.Position, (Vector3.new(0, -1, 0)))
        end

        local clone = ReplicatedStorage.Assets.Effects.Stomper:Clone()

        if not clone.PrimaryPart then
            return nil
        end

        clone.PrimaryPart.Position = hitCFrame.Position
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil)
        task.delay(0.5, function() -- line: 257
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)

    p13.sceneMaid:GiveTask(v8)
end

function self.setupRollingObjects(p15) -- line: 263
    -- upvalues: default (copy), AudioManager (copy), WatchCollectionTag (copy), Maid (copy), GameSound (copy)
    local v9 = WatchCollectionTag("ActiveRollingObject", function(p16) -- line: 264
        -- upvalues: p15 (copy), default (copy), AudioManager (copy), Maid (copy), GameSound (copy)
        local v10 = p16:WaitForChild("Boulder", 5)

        if not v10 then
            default.Warn("HalloweenObbySceneController: \"Boulder\" did not appear under " .. p16:GetFullName())

            return nil
        end

        p16.PrimaryPart = v10

        local v11 = Maid.new()

        p15.sceneMaid:GiveTask(v11)

        local v12 = AudioManager:playAudio(GameSound.ROLLING_BOULDER_LOOP, {
            looped = true,
            volumeMultiplier = 1.3,
            rollOffMinDistance = 50,
            rollOffMaxDistance = 200,
            parent = v10
        })

        v11:GiveTask(function() -- line: 280
            -- upvalues: v12 (copy)
            if v12 ~= nil then
                v12:Destroy()
            end
        end)
        p15.sceneMaid:GiveTask(p16.Destroying:Connect(function() -- line: 306
            -- upvalues: v11 (copy)
            v11:DoCleaning()
        end))
    end)

    p15.sceneMaid:GiveTask(v9)
end

function self.setupEntryGate(p17) -- line: 312
    -- upvalues: KnitClient2 (copy), Players (copy), RunService (copy), TweenService (copy), Workspace (copy)
    local sceneAssets = p17.sceneAssets

    if sceneAssets ~= nil then
        sceneAssets = sceneAssets.EntryGate
    end

    if not sceneAssets then
        return
    end

    local OpenGatePrompt = sceneAssets.EntryGate.GateLeft.Poles.OpenGatePrompt

    if not OpenGatePrompt then
        return nil
    end

    KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        ActionText = "Start Obby",
        ObjectText = "Get Ready!",
        HoldDuration = 2,
        MaxActivationDistance = 12,
        RequiresLineOfSight = false,
        Parent = OpenGatePrompt
    }).Triggered:Connect(function(_) -- line: 331
        -- upvalues: p17 (copy)
        p17.remotes:Get("ActivateObbyScene"):SendToServer()
    end)
    p17.remotes:Get("ObbyActivatedScene"):Connect(function() -- line: 334
        -- upvalues: p17 (copy), sceneAssets (ref), Players (copy), RunService (copy), TweenService (copy), Workspace (copy)
        local CurrentCamera = Workspace.CurrentCamera

        if not CurrentCamera then
            return nil
        end

        RunService:BindToRenderStep("obby-player-vis", Enum.RenderPriority.Last.Value - 1, function() -- line: 340
            -- upvalues: Players (copy)
            local Character = Players.LocalPlayer.Character

            if Character == nil then
                return
            end

            local Descendants = Character:GetDescendants()

            local function v13(p19) -- line: 344
                if p19:IsA("BasePart") then
                    p19.LocalTransparencyModifier = 0
                end
            end

            for v14, v15 in Descendants do
                local _ = v14 - 1

                if v15:IsA("BasePart") then
                    v15.LocalTransparencyModifier = 0
                end
            end
        end)

        local CameraType = CurrentCamera.CameraType

        CurrentCamera.CameraType = Enum.CameraType.Scriptable

        local v16 = TweenService:Create(CurrentCamera, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            CFrame = sceneAssets.EntryCutscene.GateCameraPos.CFrame
        })

        v16:Play()
        p17:animateGateOpen(sceneAssets.EntryGate)

        local connection

        connection = v16.Completed:Connect(function() -- line: 364
            -- upvalues: CurrentCamera (copy), connection (ref), sceneAssets (ref), TweenService (copy)
            connection:Disconnect()

            local FogRisingCameraPos = sceneAssets.EntryCutscene.FogRisingCameraPos
            local v17 = TweenService:Create(CurrentCamera, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                CFrame = FogRisingCameraPos.CFrame
            })

            v17:Play()

            local connection2

            connection2 = v17.Completed:Connect(function() -- line: 372
                -- upvalues: connection2 (ref)
                connection2:Disconnect()
            end)
        end)
        task.delay(5, function() -- line: 377
            -- upvalues: CurrentCamera (copy), CameraType (copy), RunService (copy)
            CurrentCamera.CameraType = CameraType
            RunService:UnbindFromRenderStep("obby-player-vis")
        end)
    end)
end

function self.setupBridgeTest(p20) -- line: 384
    -- upvalues: Flamework (copy), WatchCollectionTag (copy), KnitClient2 (copy)
    local v18 = WatchCollectionTag("obby_bridge_test_evaluator", function(p21) -- line: 385
        -- upvalues: p20 (copy), Flamework (copy), KnitClient2 (copy)
        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Open Gate",
            ObjectText = "Locked Gate",
            HoldDuration = 1.2,
            MaxActivationDistance = 12,
            RequiresLineOfSight = false,
            Parent = p21
        }).Triggered:Connect(function(_) -- line: 395
            -- upvalues: p20 (copy), Flamework (copy)
            p20.remotes:Get("EvaluateBridgeTest"):CallServerAsync():andThen(function(p23) -- line: 397
                -- upvalues: Flamework (copy)
                if not p23 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                        message = "Can't open the gate. I should check the bridge for clues"
                    })
                end
            end)
        end)
        p20.remotes:Get("BridgeTestSuccess"):Connect(function() -- line: 407
            -- upvalues: p20 (copy)
            local sceneAssets = p20.sceneAssets

            if sceneAssets ~= nil then
                sceneAssets = sceneAssets.BridgeTestSection.BridgeLeftGate
            end

            local sceneAssets2 = p20.sceneAssets

            if sceneAssets2 ~= nil then
                sceneAssets2 = sceneAssets2.BridgeTestSection.BridgeRightGate
            end

            if sceneAssets and sceneAssets2 then
                p20:animateGateOpen(sceneAssets)
                p20:animateGateOpen(sceneAssets2)
            end
        end)
    end)

    p20.sceneMaid:GiveTask(v18)
end

function self.setupWinArea(p24) -- line: 426
    local sceneAssets = p24.sceneAssets

    if sceneAssets ~= nil then
        sceneAssets = sceneAssets.WinningRoom
    end

    if not sceneAssets then
        return nil
    end

    p24:setupEscapeRope()
end

function self.setupEscapeRope(p25) -- line: 437
    -- upvalues: Flamework (copy), default (copy), KnitClient2 (copy), Maid (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), AnimationType (copy), ProdAnimations (copy)
    local sceneAssets = p25.sceneAssets

    if sceneAssets ~= nil then
        sceneAssets = sceneAssets.WinningRoom
    end

    if not sceneAssets then
        return nil
    end

    local Rope = sceneAssets.Rope
    local ProximityPrompt = Rope.ProximityPrompt
    local v19 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        ActionText = "Escape!",
        ObjectText = "Rope",
        HoldDuration = 2,
        MaxActivationDistance = 12,
        RequiresLineOfSight = false,
        Parent = ProximityPrompt
    })

    p25.sceneMaid:GiveTask(v19.Triggered:Connect(function(_) -- line: 456
        -- upvalues: p25 (copy), Flamework (copy)
        p25.remotes:Get("AttemptEscapeObby"):CallServerAsync():andThen(function(p27) -- line: 458
            -- upvalues: Flamework (copy)
            if not p27 then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "Not all explorers are in the ending room!"
                })
            end
        end)
    end))
    p25.sceneMaid:GiveTask(p25.remotes:Get("EscapeObby"):Connect(function(p28) -- line: 468
        -- upvalues: p25 (copy), sceneAssets (ref), Rope (copy), default (copy), Maid (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), AnimationType (copy), ProdAnimations (copy)
        local v20 = Maid.new()

        p25.sceneMaid:GiveTask(v20)

        local CurrentCamera = Workspace.CurrentCamera

        if not CurrentCamera then
            return nil
        end

        local CameraType, FieldOfView = CurrentCamera.CameraType, CurrentCamera.FieldOfView

        CurrentCamera.CameraType = Enum.CameraType.Scriptable

        local v21 = TweenService:Create(CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            CFrame = sceneAssets.EscapeCutscene.ClimbingRope.CFrame
        })

        TweenService:Create(CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            FieldOfView = 35
        })
        v21:Play()
        v20:GiveTask((v21.Completed:Connect(function() -- line: 486
            -- upvalues: p28 (copy), v20 (copy), Rope (copy), default (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), AnimationType (copy), ProdAnimations (copy)
            task.spawn(function() -- line: 487
                -- upvalues: p28 (copy), v20 (copy), Rope (copy), default (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), AnimationType (copy), ProdAnimations (copy)
                local winningPlayers = p28.winningPlayers

                local function v22(p29) -- line: 490
                    -- upvalues: v20 (copy), Players (copy)
                    local PlayerByUserId = Players:GetPlayerByUserId(p29)

                    if PlayerByUserId ~= nil then
                        local Character = PlayerByUserId.Character

                        if Character ~= nil then
                            local Descendants = Character:GetDescendants()

                            local function v23(p30) -- line: 497
                                if p30:IsA("BasePart") and p30.Transparency == 0 then
                                    p30.Transparency = 1
                                    p30:SetAttribute("CameraHidden", true)
                                end
                            end

                            for v24, v25 in Descendants do
                                local _ = v24 - 1

                                if v25:IsA("BasePart") and v25.Transparency == 0 then
                                    v25.Transparency = 1
                                    v25:SetAttribute("CameraHidden", true)
                                end
                            end
                        end
                    end

                    v20:GiveTask(function() -- line: 508
                        -- upvalues: PlayerByUserId (copy)
                        if PlayerByUserId == nil then
                            return
                        end

                        local Character = PlayerByUserId.Character

                        if Character ~= nil then
                            local Descendants = Character:GetDescendants()

                            local function v26(p31) -- line: 514
                                local BasePart = p31:IsA("BasePart") and p31.Name ~= "HumanoidRootPart" and p31:GetAttribute("CameraHidden")

                                if BasePart ~= 0 and BasePart == BasePart and BasePart ~= "" and BasePart then
                                    p31.Transparency = 0
                                end
                            end

                            for v27, v28 in Descendants do
                                local _ = v27 - 1
                                local BasePart = v28:IsA("BasePart") and v28.Name ~= "HumanoidRootPart" and v28:GetAttribute("CameraHidden")

                                if BasePart ~= 0 and BasePart == BasePart and BasePart ~= "" and BasePart then
                                    v28.Transparency = 0
                                end
                            end
                        end
                    end)
                end

                for v29, v30 in winningPlayers do
                    v22(v30, v29 - 1, winningPlayers)
                end

                local winningPlayers2 = p28.winningPlayers

                local function v31(p32) -- line: 531
                    -- upvalues: v20 (copy), Rope (copy), default (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), AnimationType (copy), ProdAnimations (copy)
                    local PlayerByUserId = Players:GetPlayerByUserId(p32)
                    local v32 = not PlayerByUserId

                    if not v32 then
                        v32 = not (if PlayerByUserId == nil then PlayerByUserId else PlayerByUserId.Character)
                    end

                    if not v32 then
                        PlayerByUserId.Character.Archivable = true

                        local clone = PlayerByUserId.Character:Clone()
                        local Descendants = clone:GetDescendants()

                        local function v33(p33) -- line: 549
                            if p33:IsA("BasePart") and p33.Name ~= "HumanoidRootPart" then
                                p33.Transparency = 0
                            end
                        end

                        for v34, v35 in Descendants do
                            local _ = v34 - 1

                            if v35:IsA("BasePart") and v35.Name ~= "HumanoidRootPart" then
                                v35.Transparency = 0
                            end
                        end

                        clone.Parent = Workspace

                        local RopePosition = Rope.Position
                        local v37 = Vector3.new(-Rope.Size.X / 2 - 1, 15, 0)

                        clone:PivotTo(CFrame.new(RopePosition - v37) * CFrame.Angles(0, 1.5707963267948966, 0))
                        v20:GiveTask(function() -- line: 564
                            -- upvalues: PlayerByUserId (copy), clone (copy)
                            clone:Destroy()

                            if PlayerByUserId.Character then
                                PlayerByUserId.Character.Archivable = false
                            end
                        end)

                        local v38 = clone:WaitForChild("Humanoid", 5)

                        if v38 then
                            local v39 = v38:WaitForChild("Animator", 5)

                            if v39 then
                                local track = v39:LoadAnimation(make("Animation", {
                                    AnimationId = ProdAnimations[AnimationType.CLIMB_ROPE]
                                }))

                                track.Looped = true
                                track:Play()

                                if clone.PrimaryPart then
                                    TweenService:Create(clone.PrimaryPart, TweenInfo.new(7), {
                                        CFrame = clone:GetPrimaryPartCFrame() + Vector3.new(0, 40, 0)
                                    }):Play()
                                end

                                task.wait(1)

                                return
                            end

                            default.Warn("HalloweenObbySceneController: \"Animator\" did not appear under " .. v38:GetFullName())
                        else
                            default.Warn("HalloweenObbySceneController: \"Humanoid\" did not appear under " .. clone:GetFullName())
                        end
                    end

                    return nil
                end

                for v41, v42 in winningPlayers2 do
                    v31(v42, v41 - 1, winningPlayers2)
                end
            end)
        end)))
        task.delay(8, function() -- line: 609
            -- upvalues: v20 (copy), CurrentCamera (copy), CameraType (copy), FieldOfView (copy)
            CurrentCamera.CameraType = CameraType
            CurrentCamera.FieldOfView = FieldOfView
            v20:DoCleaning()
        end)
    end))
end

KnitClient.CreateController(self.new())

return nil
