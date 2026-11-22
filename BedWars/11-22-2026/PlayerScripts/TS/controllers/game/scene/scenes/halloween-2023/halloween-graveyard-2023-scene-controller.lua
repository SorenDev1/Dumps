-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, TweenService, Workspace = services.Players, services.RunService, services.TweenService, services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local HalloweenEventEnvironment = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "games", "halloween-event", "ambient", "halloween-event-environment").HalloweenEventEnvironment
local FadeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "fade", "fade-util").FadeUtil
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "constants", "halloween-graveyard-2023-scene-constants")
local CandleColorsPair, CandleOctavePair = v1.CandleColorsPair, v1.CandleOctavePair
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseSceneController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-scene-controller").BaseSceneController
local CandlesDiscovered = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "candles-discovered").CandlesDiscovered
local _ = {
    fadeInDuration = 0.5,
    fadeOutDuration = 0.5,
    fadeWaitDuration = 1
}
local _ = {
    fadeInDuration = 0.5,
    fadeOutDuration = 0.5,
    fadeWaitDuration = 2
}
local _ = {
    fadeInDuration = 0.12,
    fadeOutDuration = 0.12,
    fadeWaitDuration = 0.75
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 65
        return "HalloweenGraveyard2023SceneController"
    end,
    __index = BaseSceneController
})

self.__index = self

function self.new(...) -- line: 71
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 75
    -- upvalues: Maid (copy), signal (copy), default3 (copy), SceneKey (copy), BaseSceneController (copy)
    BaseSceneController.constructor(p1, SceneKey.HALLOWEEN_GRAVEYARD_2023)
    p1.Name = "HalloweenGraveyard2023Scene"
    p1.remotes = default3.Client:GetNamespace("HalloweenGraveyard2023")
    p1.entryCutscenePoints = {
        altarCameraPos = CFrame.new(),
        altarCameraLookAt = CFrame.new(),
        gateCameraPos = CFrame.new(),
        gateCameraLookAt = CFrame.new()
    }
    p1.exitCutscenePoints = {
        altarCameraPos = CFrame.new(),
        altarCameraLookAt = CFrame.new()
    }
    p1.sceneMaid = Maid.new()
    p1.sceneSignals = {
        candlesDiscoveredSignal = signal.new()
    }
end

function self.KnitStart(p2) -- line: 94
    -- upvalues: BaseSceneController (copy)
    BaseSceneController.KnitStart(p2)
end

function self.onSceneLoadingScreenStart(p3) -- line: 97
    -- upvalues: KnitClient (copy), AnimationType (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = { AnimationType.HALLOWEEN_ALTAR_JUMP },
        sounds = {
            GameSound.SKULL_ALTAR,
            GameSound.GATE_OPENING
        }
    })
    p3:setupEnvironment()
    p3:startAudioLoops()
end

function self.onSceneStart(p4) -- line: 105
    p4:parseCutscenePoints()
    p4:handleServerEvents()
    p4:setupGateButton()
end

function self.onSceneShutdown(p5) -- line: 114
    -- upvalues: src2 (copy)
    p5.sceneMaid:DoCleaning()

    if p5.candlesDiscoveredTree then
        src2.unmount(p5.candlesDiscoveredTree)
    end
end

function self.setupEnvironment(_) -- line: 121
    -- upvalues: KnitClient (copy), HalloweenEventEnvironment (copy)
    KnitClient.Controllers.EnvironmentController:setupEnvironment(HalloweenEventEnvironment)
end

function self.cleanupEnvironment(_) -- line: 124
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.EnvironmentController:cleanupEnvironment()
end

function self.startAudioLoops(p8) -- line: 127
    -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy)
    local v4 = AudioManager:playAudio(GameSound.GRAVEYARD_AMBIENCE_LOOP, {
        looped = true
    })

    p8.sceneMaid:GiveTask(function() -- line: 132
        -- upvalues: v4 (copy)
        if v4 ~= nil then
            v4:Stop()
        end

        if v4 ~= nil then
            v4:Destroy()
        end
    end)

    local v5 = AudioManager:playAudio(GameSound.GRAVEYARD_MUSIC_LOOP, {
        looped = true,
        bus = BedWarsAudioBuses.MATCH_MUSIC
    })

    p8.sceneMaid:GiveTask(function() -- line: 147
        -- upvalues: v5 (copy)
        if v5 ~= nil then
            v5:Stop()
        end

        if v5 ~= nil then
            v5:Destroy()
        end
    end)
end

function self.parseCutscenePoints(p9) -- line: 158
    p9.entryCutscenePoints.gateCameraPos = p9.sceneAssets.Assets.Cutscenes.EntryCutscene.GateCameraPos.CFrame
    p9.entryCutscenePoints.gateCameraLookAt = p9.sceneAssets.Assets.Cutscenes.EntryCutscene.GateCameraLookAt.CFrame
    p9.entryCutscenePoints.altarCameraPos = p9.sceneAssets.Assets.Cutscenes.EntryCutscene.AltarCameraPos.CFrame
    p9.entryCutscenePoints.altarCameraLookAt = p9.sceneAssets.Assets.Cutscenes.EntryCutscene.AltarCameraLookAt.CFrame
    p9.exitCutscenePoints.altarCameraPos = p9.sceneAssets.Assets.Cutscenes.ExitCutscene.AltarCameraPos.CFrame
    p9.exitCutscenePoints.altarCameraLookAt = p9.sceneAssets.Assets.Cutscenes.ExitCutscene.AltarCameraLookAt.CFrame
end

function self.handleServerEvents(p10) -- line: 168
    p10.remotes:OnEvent("GateOpenSuccess", function() -- line: 170
        -- upvalues: p10 (copy)
        p10:openGate()
    end)
    p10.remotes:OnEvent("CandleColorCheck", function() -- line: 173
        -- upvalues: p10 (copy)
        p10:check()
    end)
    p10.remotes:OnEvent("PuzzleSolved", function() -- line: 176
        -- upvalues: p10 (copy)
        p10:exitCutscene()
    end)
    p10.remotes:OnEvent("CandleDiscovered", function(p11) -- line: 179
        -- upvalues: p10 (copy)
        p10.sceneSignals.candlesDiscoveredSignal:Fire(p11.candleCount)
    end)
end

function self.showCandlesDiscoveredUI(p12) -- line: 183
    -- upvalues: default (copy), src2 (copy), Players (copy), CandlesDiscovered (copy)
    local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v6 then
        default.Warn("HalloweenGraveyard2023SceneController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    p12.candlesDiscoveredTree = src2.mount(src2.createElement(CandlesDiscovered, {
        candlesDiscoveredSignal = p12.sceneSignals.candlesDiscoveredSignal
    }), v6)
end

function self.setupGateButton(p13) -- line: 194
    -- upvalues: KnitClient2 (copy)
    local sceneAssets = p13.sceneAssets

    if sceneAssets ~= nil then
        sceneAssets = sceneAssets.Assets.GateButton.Button
    end

    if not sceneAssets then
        return nil
    end

    p13.gatePrompt = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        ActionText = "Open Gate",
        MaxActivationDistance = 8,
        HoldDuration = 1.2,
        RequiresLineOfSight = false,
        Parent = sceneAssets
    })

    local connection

    connection = p13.gatePrompt.Triggered:Connect(function() -- line: 212
        -- upvalues: p13 (copy), connection (ref)
        p13.remotes:Get("GateOpenRequest"):SendToServer()
        connection:Disconnect()

        if p13.gatePrompt then
            p13.gatePrompt:Destroy()
        end
    end)
end

function self.openGate(p14) -- line: 221
    -- upvalues: AudioManager (copy), TweenService (copy), GameSound (copy)
    if p14.gatePrompt then
        p14.gatePrompt:Destroy()
    end

    local sceneAssets = p14.sceneAssets

    if sceneAssets ~= nil then
        sceneAssets = sceneAssets.Assets.Entrance.EntranceGateLeft.Hinge
    end

    if not sceneAssets then
        return nil
    end

    local sceneAssets2 = p14.sceneAssets

    if sceneAssets2 ~= nil then
        sceneAssets2 = sceneAssets2.Assets.Entrance.EntranceGateRight.Hinge
    end

    if not sceneAssets2 then
        return nil
    end

    local v7 = sceneAssets.CFrame * CFrame.Angles(0, 1.0471975511965976, 0)
    local v8 = sceneAssets2.CFrame * CFrame.Angles(0, -1.0471975511965976, 0)
    local v9 = TweenInfo.new(4, Enum.EasingStyle.Sine)

    TweenService:Create(sceneAssets, v9, {
        CFrame = v7
    }):Play()
    TweenService:Create(sceneAssets2, v9, {
        CFrame = v8
    }):Play()
    AudioManager:playAudio(GameSound.GATE_OPENING)
    p14:entryCutscene()
end

function self.entryCutscene(p15) -- line: 261
    -- upvalues: AnimationUtil (copy), Players (copy), RunService (copy), TweenService (copy), Workspace (copy), FadeUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    RunService:BindToRenderStep("graveyard-player-vis", Enum.RenderPriority.Last.Value - 1, function() -- line: 263
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character

        if Character == nil then
            return
        end

        local Descendants = Character:GetDescendants()

        local function v10(p16) -- line: 267
            if p16:IsA("BasePart") then
                p16.LocalTransparencyModifier = 0
            end
        end

        for v11, v12 in Descendants do
            local _ = v11 - 1

            if v12:IsA("BasePart") then
                v12.LocalTransparencyModifier = 0
            end
        end
    end)

    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local CameraType, _CFrame = CurrentCamera.CameraType, CurrentCamera.CFrame

    CurrentCamera.CameraType = Enum.CameraType.Scriptable

    local v13 = TweenService:Create(CurrentCamera, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        CFrame = CFrame.lookAt(p15.entryCutscenePoints.gateCameraPos.Position, p15.entryCutscenePoints.gateCameraLookAt.Position)
    })

    v13:Play()

    local connection

    connection = v13.Completed:Connect(function() -- line: 292
        -- upvalues: p15 (copy), CurrentCamera (copy), connection (ref), AnimationUtil (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy)
        connection:Disconnect()

        local v14 = TweenService:Create(CurrentCamera, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            CFrame = CFrame.lookAt(p15.entryCutscenePoints.altarCameraPos.Position, p15.entryCutscenePoints.altarCameraLookAt.Position)
        })

        v14:Play()

        local connection2

        connection2 = v14.Completed:Connect(function() -- line: 300
            -- upvalues: connection2 (ref), p15 (copy), AnimationUtil (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy)
            TweenService:Create(p15.sceneAssets.Assets.Altar.Model.Eyes, TweenInfo.new(1), {
                Color = Color3.fromRGB(200, 0, 0)
            }):Play()
            TweenService:Create(p15.sceneAssets.Assets.Altar.Model.Aura.SurfaceGui.ImageLabel, TweenInfo.new(1), {
                ImageTransparency = 0.8
            }):Play()

            local v16 = AnimationUtil:playAnimation(p15.sceneAssets.Assets.Altar.Model.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.HALLOWEEN_ALTAR_LOOP), {
                looped = true,
                speed = 0.25
            })

            p15.sceneMaid:GiveTask(function() -- line: 320
                -- upvalues: v16 (copy)
                if v16 ~= nil then
                    v16:Stop()
                end

                if v16 ~= nil then
                    v16:Destroy()
                end
            end)
            task.delay(1, function() -- line: 331
                -- upvalues: p15 (copy)
                p15:check()
            end)
            connection2:Disconnect()
        end)
    end)
    task.delay(25, function() -- line: 337
        -- upvalues: p15 (copy), CurrentCamera (copy), CameraType (copy), _CFrame (copy), RunService (copy), FadeUtil (copy)
        FadeUtil:fade(0.5, 1, 0.5)
        task.delay(1, function() -- line: 339
            -- upvalues: CurrentCamera (copy), CameraType (copy), _CFrame (copy)
            CurrentCamera.CameraType = CameraType
            CurrentCamera.CFrame = _CFrame
        end)
        task.delay(0.6, function() -- line: 343
            -- upvalues: RunService (copy)
            RunService:UnbindFromRenderStep("graveyard-player-vis")
        end)
        p15:showCandlesDiscoveredUI()
    end)
end

function self.check(p17) -- line: 349
    -- upvalues: AnimationUtil (copy), AudioManager (copy), make (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), CandleColorsPair (copy), CandleOctavePair (copy), GameSound (copy)
    local v18 = AnimationUtil:playAnimation(p17.sceneAssets.Assets.Altar.Model.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.HALLOWEEN_ALTAR_SKULL_ROTATE), {
        speed = 0.3
    })
    local Children = p17.sceneAssets.Assets.Altar.Points:GetChildren()

    if not Children then
        return nil
    end

    local n1 = 0

    if v18 then
        AudioManager:playAudio(GameSound.SKULL_ALTAR)
        v18:GetMarkerReachedSignal("altarPoint"):Connect(function(p18) -- line: 363
            -- upvalues: p17 (copy), Children (copy), n1 (ref), AudioManager (copy), make (copy), TweenService (copy), CandleColorsPair (copy), CandleOctavePair (copy), GameSound (copy)
            local v19

            for v20, v21 in Children do
                local _ = v20 - 1

                if v21.Name == p18 == true then
                    v19 = v21
                    break
                end

                v19 = nil
            end

            if not v19 then
                return nil
            end

            local Color = v19:GetAttribute("Color")

            v19.Color = CandleColorsPair[Color]
            task.delay(5, function() -- line: 382
                -- upvalues: v19 (ref), TweenService (copy)
                TweenService:Create(v19, TweenInfo.new(3), {
                    Color = Color3.fromRGB(54, 7, 3)
                }):Play()
            end)

            local Children2 = p17.sceneAssets.Assets.Altar.Candles:GetChildren()
            local v22

            if Children2 then
                local v23

                for v24, v25 in Children2 do
                    local _ = v24 - 1

                    if v25:GetAttribute("AltarPoint") == v19.Name == true then
                        v23 = v25
                        break
                    end

                    v23 = nil
                end

                local v26 = if v23 == nil then v23 else v23:FindFirstChildWhichIsA("Beam")

                if v19:GetAttribute("CandleColor") == v19:GetAttribute("Color") then
                    if v23 and not v26 then
                        local clone = p17.sceneAssets.Assets.Extras.Beam:Clone()

                        clone.Parent = v23
                        clone.Attachment0 = v23.MeshPart.Attachment
                        clone.Attachment1 = p17.sceneAssets.Assets.Altar.Model.Skull.Attachment
                        clone.Enabled = true
                    end

                    n1 += 1
                    v22 = GameSound.HALLOWEEN_BOSS_RUNE_EXPLODE
                else
                    if v26 ~= nil then
                        v26:Destroy()
                    end

                    v22 = GameSound.HALLOWEEN_BOSS_HIT
                end
            else
                v22 = GameSound.HALLOWEEN_BOSS_HIT
            end

            make("PitchShiftSoundEffect", {
                Parent = AudioManager:playAudioPlayer(v22, {
                    rollOffMaxDistance = 100,
                    position = p17.sceneAssets.Assets.Altar.Model.Skull.Position
                }),
                Octave = CandleOctavePair[Color]
            })
        end)
    end

    task.delay(12, function() -- line: 438
        -- upvalues: p17 (copy), n1 (ref)
        if n1 < 8 then
            p17:playExplosion()
        end
    end)
end

function self.playExplosion(p19) -- line: 444
    -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), Workspace (copy), default2 (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_SPAWN, {
        position = p19.sceneAssets.Assets.Altar.Model.Skull.Position
    })

    local clone = p19.sceneAssets.Assets.Extras.CurseExplosionEffect:Clone()

    clone.Parent = Workspace
    clone:PivotTo(p19.sceneAssets.Assets.Altar.Model.Skull.CFrame)

    local v28 = default2(1.5, Linear, function(p20) -- line: 451
        -- upvalues: clone (copy)
        clone:ScaleTo(80 * p20)
        clone:PivotTo(clone:GetPivot() * CFrame.Angles(0, 0.2617993877991494, 0))

        for v29, child in (clone:GetChildren()) do
            local _ = v29 - 1

            if child:IsA("BasePart") then
                child.LocalTransparencyModifier = math.max(0.5, p20)
            end
        end
    end)

    task.spawn(function() -- line: 467
        -- upvalues: clone (copy), v28 (copy)
        v28:Wait()
        clone:Destroy()
    end)
    KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Vector3.new(0, -4, 0), {
        cycles = 16,
        duration = 2,
        magnitude = 0.8
    })
end

function self.exitCutscene(p21) -- line: 477
    -- upvalues: RuntimeLib (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), RunService (copy), TweenService (copy), Workspace (copy), FadeUtil (copy), AnimationType (copy), GameAnimationUtil (copy), PlayerEntity (copy), EntityUtil (copy), GameSound (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local CameraType, _CFrame = CurrentCamera.CameraType, CurrentCamera.CFrame

    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Vector3.new(0, -4, 0), {
        cycles = 24,
        duration = 3,
        magnitude = 0.8
    })
    FadeUtil:fade(0.12, 0.75, 0.12)
    task.delay(0.12, function() -- line: 493
        -- upvalues: p21 (copy), CurrentCamera (copy), RuntimeLib (copy), AnimationUtil (copy), AudioManager (copy), Players (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), PlayerEntity (copy), EntityUtil (copy), GameSound (copy)
        CurrentCamera.CFrame = CFrame.lookAt(p21.exitCutscenePoints.altarCameraPos.Position, p21.exitCutscenePoints.altarCameraLookAt.Position)

        local v30 = AudioManager:playAudioPlayer(GameSound.ROCK_RUMBLE)

        if v30 then
            v30.PlaybackRegion = NumberRange.new(0, 4)
            task.delay(2, function() -- line: 498
                -- upvalues: v30 (copy), TweenService (copy)
                TweenService:Create(v30, TweenInfo.new(2), {
                    Volume = 0
                }):Play()
            end)
        end

        local v31 = EntityUtil:getAliveEntityInstances()

        local function v32(p22) -- line: 506
            -- upvalues: EntityUtil (copy)
            return EntityUtil:getEntity(p22)
        end

        local t4 = {}
        local n2 = 0

        for v33, v34 in v31 do
            local _ = v33 - 1
            local v35 = EntityUtil:getEntity(v34)

            if v35 ~= nil then
                n2 += 1
                t4[n2] = v35
            end
        end

        local function v36(p23) -- line: 520
            -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
            return RuntimeLib.instanceof(p23, PlayerEntity)
        end

        local t5 = {}
        local n3 = 0

        for v37, v38 in t4 do
            local _ = v37 - 1

            if RuntimeLib.instanceof(v38, PlayerEntity) == true then
                n3 += 1
                t5[n3] = v38
            end
        end

        local Children = p21.sceneAssets.Assets.Cutscenes.ExitCutscene.PlayerPositions:GetChildren()
        local v39 = false
        local n4 = 0

        while true do
            if v39 then
                n4 += 1
            else
                v39 = true
            end

            if not (n4 < #t5) then
                break
            end

            local v40 = t5[n4 + 1]
            local CFrame = Children[n4 % #Children + 1].CFrame

            if CFrame then
                local v41 = v40:getInstance()

                v41.Archivable = true

                local clone = v41:Clone()

                v41.Archivable = false

                local v42 = "graveyard-player-invis-" .. tostring(n4)

                RunService:BindToRenderStep(v42 .. tostring(n4), Enum.RenderPriority.Last.Value - 1, function() -- line: 557
                    -- upvalues: v41 (copy), Players (copy)
                    local PlayerFromCharacter = Players:GetPlayerFromCharacter(v41)

                    if PlayerFromCharacter ~= nil then
                        local Character = PlayerFromCharacter.Character

                        if Character ~= nil then
                            local Descendants = Character:GetDescendants()

                            local function v45(p24) -- line: 564
                                if p24:IsA("BasePart") then
                                    p24.LocalTransparencyModifier = 1
                                end
                            end

                            for v46, v47 in Descendants do
                                local _ = v46 - 1

                                if v47:IsA("BasePart") then
                                    v47.LocalTransparencyModifier = 1
                                end
                            end
                        end
                    end
                end)
                task.delay(11.88, function() -- line: 575
                    -- upvalues: v42 (copy), RunService (copy)
                    RunService:UnbindFromRenderStep(v42)
                end)

                if clone then
                    clone.Parent = Workspace
                    clone.PrimaryPart.Anchored = true
                    clone:PivotTo(CFrame)
                    p21.sceneMaid:GiveTask(clone)
                    task.delay(n4 * 2 + 1, function() -- line: 585
                        -- upvalues: clone (copy), p21 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
                        local v48 = AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.HALLOWEEN_ALTAR_JUMP))

                        if not v48 then
                            return
                        end

                        v48:GetMarkerReachedSignal("pause"):Connect(function() -- line: 588
                            -- upvalues: v48 (copy)
                            v48:AdjustSpeed(0)
                        end)
                        p21.sceneMaid:GiveTask(function() -- line: 591
                            -- upvalues: v48 (copy)
                            v48:Stop()
                            v48:Destroy()
                        end)
                    end)
                end
            end
        end
    end)
    task.delay(12, function() -- line: 601
        -- upvalues: CurrentCamera (copy), CameraType (copy), _CFrame (copy), FadeUtil (copy)
        FadeUtil:fade(0.5, 2, 0.5):andThen(function() -- line: 603
            -- upvalues: CurrentCamera (copy), CameraType (copy), _CFrame (copy)
            CurrentCamera.CameraType = CameraType
            CurrentCamera.CFrame = _CFrame
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
