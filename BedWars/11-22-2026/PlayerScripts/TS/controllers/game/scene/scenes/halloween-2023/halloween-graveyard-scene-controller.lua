-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local HalloweenEventEnvironment = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "games", "halloween-event", "ambient", "halloween-event-environment").HalloweenEventEnvironment
local FadeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "fade", "fade-util").FadeUtil
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseSceneController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-scene-controller").BaseSceneController
local ClueDiscovered = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "clue-discovered").ClueDiscovered
local ClueHud = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "clue-hud").ClueHud
local _ = {
    fadeInDuration = 0.5,
    fadeOutDuration = 0.5,
    fadeWaitDuration = 1
}
local _ = {
    fadeInDuration = 0.05,
    fadeOutDuration = 0.05,
    fadeWaitDuration = 2
}
local _ = {
    fadeInDuration = 0.12,
    fadeOutDuration = 0.12,
    fadeWaitDuration = 0.75
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 65
        return "HalloweenGraveyardSceneController"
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
    -- upvalues: Maid (copy), signal (copy), default2 (copy), SceneKey (copy), BaseSceneController (copy)
    BaseSceneController.constructor(p1, SceneKey.HALLOWEEN_GRAVEYARD)
    p1.Name = "HalloweenGraveyardScene"
    p1.remotes = default2.Client:GetNamespace("HalloweenGraveyard")
    p1.entryCutscenePoints = {
        bossCameraPos = CFrame.new(),
        bossCameraLookAt = CFrame.new(),
        gateCameraPos = CFrame.new(),
        gateCameraLookAt = CFrame.new()
    }
    p1.exitCutscenePoints = {
        digCameraPos = CFrame.new(),
        digCameraLookAt = CFrame.new()
    }
    p1.sceneMaid = Maid.new()
    p1.sceneSignals = {
        clueDiscoveredSignal = signal.new()
    }
    p1.cluesDiscovered = {}
end

function self.KnitStart(p2) -- line: 95
    -- upvalues: BaseSceneController (copy)
    BaseSceneController.KnitStart(p2)
end

function self.onSceneLoadingScreenStart(p3) -- line: 98
    -- upvalues: KnitClient (copy), AnimationType (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.KEEPER_SPAWN,
            AnimationType.KEEPER_ATTACK,
            AnimationType.KEEPER_WALK
        },
        sounds = { GameSound.KEEPER_SUMMON }
    })
    p3:setupEnvironment()
    p3:startAudioLoops()
end

function self.onSceneStart(p4) -- line: 106
    -- upvalues: default (copy), src2 (copy), Players (copy), ClueHud (copy)
    p4:parseCutscenePoints()
    p4:handleServerEvents()
    p4:setupGateButton()
    p4:setupGravePrompts()
    p4:setupClueRegions()

    local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v3 then
        default.Warn("HalloweenGraveyardSceneController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    p4.cludHudTree = src2.mount(src2.createElement(ClueHud, {
        clueDiscoveredSignal = p4.sceneSignals.clueDiscoveredSignal
    }), v3)
end

function self.onSceneShutdown(p5) -- line: 122
    -- upvalues: src2 (copy)
    p5.sceneMaid:DoCleaning()

    if p5.clueDiscoveredTree then
        src2.unmount(p5.clueDiscoveredTree)
    end

    if p5.cludHudTree then
        src2.unmount(p5.cludHudTree)
    end
end

function self.setupEnvironment(_) -- line: 132
    -- upvalues: KnitClient (copy), HalloweenEventEnvironment (copy)
    KnitClient.Controllers.EnvironmentController:setupEnvironment(HalloweenEventEnvironment)
end

function self.cleanupEnvironment(_) -- line: 135
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.EnvironmentController:cleanupEnvironment()
end

function self.startAudioLoops(p8) -- line: 138
    -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy)
    local v4 = AudioManager:playAudio(GameSound.GRAVEYARD_AMBIENCE_LOOP, {
        looped = true
    })

    p8.sceneMaid:GiveTask(function() -- line: 143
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

    p8.sceneMaid:GiveTask(function() -- line: 158
        -- upvalues: v5 (copy)
        if v5 ~= nil then
            v5:Stop()
        end

        if v5 ~= nil then
            v5:Destroy()
        end
    end)
end

function self.parseCutscenePoints(p9) -- line: 169
    p9.entryCutscenePoints.gateCameraPos = p9.sceneAssets.Assets.Cutscenes.EntryCutscene.GateCameraPos.CFrame
    p9.entryCutscenePoints.gateCameraLookAt = p9.sceneAssets.Assets.Cutscenes.EntryCutscene.GateCameraLookAt.CFrame
    p9.entryCutscenePoints.bossCameraPos = p9.sceneAssets.Assets.Cutscenes.EntryCutscene.BossCameraPos.CFrame
    p9.entryCutscenePoints.bossCameraLookAt = p9.sceneAssets.Assets.Cutscenes.EntryCutscene.BossCameraLookAt.CFrame
    p9.exitCutscenePoints.digCameraPos = p9.sceneAssets.Assets.Cutscenes.ExitCutscene.DigCameraPos.CFrame
    p9.exitCutscenePoints.digCameraLookAt = p9.sceneAssets.Assets.Cutscenes.ExitCutscene.DigCameraLookAt.CFrame
end

function self.handleServerEvents(p10) -- line: 180
    p10.remotes:OnEvent("GateOpenSuccess", function() -- line: 182
        -- upvalues: p10 (copy)
        p10:openGate()
    end)
    p10.remotes:OnEvent("GraveDigResult", function(p11) -- line: 186
        -- upvalues: p10 (copy)
        if p11.success then
            p10:onGraveDigSuccess(p11.player, p11.grave)
        else
            p10:onGraveDigFail(p11.player)
        end
    end)
    p10.remotes:OnEvent("ClueDiscovered", function(p12) -- line: 193
        -- upvalues: p10 (copy)
        p10:onClueDiscovered(p12, false)
    end)
end

function self.setupGateButton(p13) -- line: 197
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

    connection = p13.gatePrompt.Triggered:Connect(function() -- line: 215
        -- upvalues: p13 (copy), connection (ref)
        p13.remotes:Get("GateOpenRequest"):SendToServer()
        connection:Disconnect()

        if p13.gatePrompt then
            p13.gatePrompt:Destroy()
        end
    end)
end

function self.openGate(p14) -- line: 224
    -- upvalues: AudioManager (copy), KnitClient (copy), TweenService (copy), AnimationType (copy), GameSound (copy)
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

    local v6 = sceneAssets.CFrame * CFrame.Angles(0, 1.0471975511965976, 0)
    local v7 = sceneAssets2.CFrame * CFrame.Angles(0, -1.0471975511965976, 0)
    local v8 = TweenInfo.new(4, Enum.EasingStyle.Sine)

    TweenService:Create(sceneAssets, v8, {
        CFrame = v6
    }):Play()
    TweenService:Create(sceneAssets2, v8, {
        CFrame = v7
    }):Play()
    AudioManager:playAudio(GameSound.GATE_OPENING)
    p14:entryCutscene()
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.GRAVEYARD_DIG,
            AnimationType.GRAVEYARD_JUMP
        },
        sounds = {
            GameSound.WEREWOLF_HEARTBEAT,
            GameSound.KEEPER_ROAR,
            GameSound.KEEPER_ATTACK
        }
    })
end

function self.setupGravePrompts(p15) -- line: 268
    -- upvalues: KnitClient2 (copy)
    local sceneAssets = p15.sceneAssets

    if sceneAssets ~= nil then
        sceneAssets = sceneAssets.Assets.Graveyard:GetChildren()
    end

    if not sceneAssets then
        return nil
    end

    local function v9(p16) -- line: 278
        -- upvalues: p15 (copy), KnitClient2 (copy)
        local v10 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Dig Grave",
            MaxActivationDistance = 10,
            HoldDuration = 1,
            RequiresLineOfSight = false,
            Parent = p16.Bed.ProximityPrompt
        })

        if p15.digPrompts then
            table.insert(p15.digPrompts, v10)

            local _ = #p15.digPrompts
        else
            p15.digPrompts = { v10 }

            local _ = p15.digPrompts
        end

        v10.Triggered:Connect(function() -- line: 294
            -- upvalues: p16 (copy), p15 (copy)
            p15.remotes:Get("GraveDigRequest"):SendToServer({
                grave = p16
            })
        end)
    end

    for v11, v12 in sceneAssets do
        v9(v12, v11 - 1, sceneAssets)
    end
end

function self.setupClueRegions(p17) -- line: 304
    -- upvalues: default (copy), make (copy), src2 (copy), Players (copy), ClueDiscovered (copy)
    local sceneAssets = p17.sceneAssets

    if sceneAssets ~= nil then
        sceneAssets = sceneAssets.Assets.Clues:GetChildren()
    end

    if sceneAssets then
        local function v13(p18) -- line: 313
            -- upvalues: p17 (copy), make (copy), Players (copy)
            local Symbol = p18:GetAttribute("Symbol")

            if Symbol == "" or not Symbol then
                return nil
            end

            local v14 = make("Part", {
                Anchored = true,
                CanCollide = false,
                CanQuery = false,
                CanTouch = true,
                Size = Vector3.new(50, 40, 50),
                Transparency = 1,
                Position = p18.Position,
                Parent = p18
            })
            local connection

            connection = v14.Touched:Connect(function(p19) -- line: 330
                -- upvalues: Symbol (copy), v14 (copy), connection (ref), p17 (copy), Players (copy)
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart
                end

                if p19 ~= Character or table.find(p17.cluesDiscovered, Symbol) ~= nil then
                    return nil
                end

                table.insert(p17.cluesDiscovered, Symbol)
                connection:Disconnect()
                v14:Destroy()
                p17:onClueDiscovered(Symbol, true)
            end)
        end

        for v15, v16 in sceneAssets do
            v13(v16, v15 - 1, sceneAssets)
        end

        local v17 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v17 then
            p17.clueDiscoveredTree = src2.mount(src2.createElement(ClueDiscovered, {
                clueDiscoveredSignal = p17.sceneSignals.clueDiscoveredSignal
            }), v17)

            return
        end

        default.Warn("HalloweenGraveyardSceneController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())
    end

    return nil
end

function self.onClueDiscovered(p20, p21, p22) -- line: 363
    -- upvalues: AudioManager (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.CLUE_DISCOVERED)

    if p22 then
        p20.remotes:Get("FoundClue"):SendToServer(p21)
    end

    p20.sceneSignals.clueDiscoveredSignal:Fire(p21)
end

function self.entryCutscene(p23) -- line: 370
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), FadeUtil (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    RunService:BindToRenderStep("graveyard-player-vis", Enum.RenderPriority.Last.Value - 1, function() -- line: 372
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character

        if Character == nil then
            return
        end

        local Descendants = Character:GetDescendants()

        local function v18(p24) -- line: 376
            if p24:IsA("BasePart") then
                p24.LocalTransparencyModifier = 0
            end
        end

        for v19, v20 in Descendants do
            local _ = v19 - 1

            if v20:IsA("BasePart") then
                v20.LocalTransparencyModifier = 0
            end
        end
    end)

    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local CameraType, _CFrame = CurrentCamera.CameraType, CurrentCamera.CFrame

    CurrentCamera.CameraType = Enum.CameraType.Scriptable

    local v21 = TweenService:Create(CurrentCamera, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        CFrame = CFrame.lookAt(p23.entryCutscenePoints.gateCameraPos.Position, p23.entryCutscenePoints.gateCameraLookAt.Position)
    })

    v21:Play()

    local clone, connection

    connection = v21.Completed:Connect(function() -- line: 403
        -- upvalues: p23 (copy), CurrentCamera (copy), clone (ref), connection (ref), AnimationUtil (copy), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        connection:Disconnect()

        local v22 = TweenService:Create(CurrentCamera, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            CFrame = CFrame.lookAt(p23.entryCutscenePoints.bossCameraPos.Position, p23.entryCutscenePoints.bossCameraLookAt.Position)
        })

        v22:Play()

        local connection2

        connection2 = v22.Completed:Connect(function() -- line: 411
            -- upvalues: connection2 (ref), p23 (copy), clone (ref), AnimationUtil (copy), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
            connection2:Disconnect()

            local v23 = p23.entryCutscenePoints.bossCameraLookAt.Position - Vector3.new(0, 50, 0)

            clone = ReplicatedStorage.Assets.Misc.GraveKeeper:Clone()
            clone:PivotTo(CFrame.new(v23))

            local Humanoid = clone:FindFirstChild("Humanoid")

            if Humanoid ~= nil then
                Humanoid = Humanoid:FindFirstChild("Animator")
            end

            local v24 = GameAnimationUtil:getAssetId(AnimationType.KEEPER_SPAWN)

            clone.Parent = Workspace

            local PrimaryPart = clone.PrimaryPart
            local v25 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            local bossCameraLookAtPosition = p23.entryCutscenePoints.bossCameraLookAt.Position
            local v27 = Vector3.new(0, clone:GetExtentsSize().Y / 2, 0)

            TweenService:Create(PrimaryPart, v25, {
                CFrame = CFrame.new(bossCameraLookAtPosition + v27)
            }):Play()
            AnimationUtil:playAnimation(Humanoid, v24)
            AudioManager:playAudio(GameSound.KEEPER_SUMMON)
            p23:applySceneScreenShake()
        end)
    end)
    task.delay(8, function() -- line: 441
        -- upvalues: CurrentCamera (copy), CameraType (copy), _CFrame (copy), clone (ref), RunService (copy), FadeUtil (copy)
        FadeUtil:fade(0.5, 1, 0.5)
        task.delay(1, function() -- line: 443
            -- upvalues: CurrentCamera (copy), CameraType (copy), _CFrame (copy)
            CurrentCamera.CameraType = CameraType
            CurrentCamera.CFrame = _CFrame
        end)
        task.delay(0.6, function() -- line: 447
            -- upvalues: clone (ref), RunService (copy)
            local clone2 = clone

            if clone2 ~= nil then
                clone2:Destroy()
            end

            RunService:UnbindFromRenderStep("graveyard-player-vis")
        end)
    end)
end

function self.onGraveDigSuccess(p25, p26, p27) -- line: 456
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), FadeUtil (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), WeldUtil (copy)
    RunService:BindToRenderStep("graveyard-dig-vis", Enum.RenderPriority.Last.Value - 1, function() -- line: 458
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character

        if Character == nil then
            return
        end

        local Descendants = Character:GetDescendants()

        local function v28(p28) -- line: 462
            if p28:IsA("BasePart") then
                p28.LocalTransparencyModifier = 0
            end
        end

        for v29, v30 in Descendants do
            local _ = v29 - 1

            if v30:IsA("BasePart") then
                v30.LocalTransparencyModifier = 0
            end
        end
    end)

    if p26 ~= Players.LocalPlayer then
        FadeUtil:fade(0.12, 0.75, 0.12)
    end

    if p25.digPrompts then
        local digPrompts = p25.digPrompts

        local function v31(p29) -- line: 479
            return p29:Destroy()
        end

        for v32, v33 in digPrompts do
            local _ = v32 - 1

            v33:Destroy()
        end
    end

    local CurrentCamera = Workspace.CurrentCamera

    if not (p26.Character and CurrentCamera) then
        return
    end

    local CameraType, _CFrame = CurrentCamera.CameraType, CurrentCamera.CFrame

    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    CurrentCamera.CFrame = CFrame.lookAt(p25.exitCutscenePoints.digCameraPos.Position, p27:GetPivot().Position or p25.exitCutscenePoints.digCameraLookAt.Position)
    ReplicatedStorage.Assets.Misc.Shovel:Clone().Parent = p26.Character
    WeldUtil:weldCharacterAccessories(p26.Character)

    local v35 = AnimationUtil:playAnimation(p26, GameAnimationUtil:getAssetId(AnimationType.GRAVEYARD_DIG))

    AudioManager:playAudio(GameSound.PIRATE_SHOVEL_DIG, {
        playbackSpeedMultiplier = 0.9
    })
    task.delay(4, function() -- line: 502
        -- upvalues: p26 (copy), CurrentCamera (copy), CameraType (copy), _CFrame (copy), v35 (copy), AnimationUtil (copy), AudioManager (copy), RunService (copy), FadeUtil (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if v35 ~= nil then
            v35:Stop()
        end

        local v36 = AnimationUtil:playAnimation(p26, GameAnimationUtil:getAssetId(AnimationType.GRAVEYARD_JUMP))

        AudioManager:playAudio(GameSound.DUCK_JUMP, {
            playbackSpeedMultiplier = 1
        })

        if v36 ~= nil then
            v36 = v36.Length
        end

        if v36 == nil then
            v36 = 3
        end

        task.delay(v36, function() -- line: 520
            -- upvalues: CurrentCamera (copy), CameraType (copy), _CFrame (copy), RunService (copy), FadeUtil (copy)
            FadeUtil:fade(0.05, 2, 0.05):andThen(function() -- line: 522
                -- upvalues: CurrentCamera (copy), CameraType (copy), _CFrame (copy)
                CurrentCamera.CameraType = CameraType
                CurrentCamera.CFrame = _CFrame
            end)
            task.delay(0.15000000000000002, function() -- line: 527
                -- upvalues: RunService (copy)
                RunService:UnbindFromRenderStep("graveyard-dig-vis")
            end)
        end)
    end)
end

function self.onGraveDigFail(p30, p31) -- line: 550
    -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), GameSound (copy), EffectUtil (copy)
    if p31 == Players.LocalPlayer and p30.digPrompts then
        local digPrompts = p30.digPrompts

        local function v37(p32) -- line: 554
            return p32:Destroy()
        end

        for v38, v39 in digPrompts do
            local _ = v38 - 1

            v39:Destroy()
        end
    end

    local clone = ReplicatedStorage.Assets.Effects.DigFail:Clone()

    clone.Anchored = true

    local Character = p31.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("LeftFoot")
    end

    if Character then
        clone.Position = Character.Position
    end

    clone.Parent = p30.sceneAssets
    task.delay(4.2, function() -- line: 574
        -- upvalues: clone (copy), AudioManager (copy), GameSound (copy), EffectUtil (copy)
        EffectUtil:playEffects({
            clone
        }, nil)
        AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_RUNE_EXPLODE, {
            rollOffMaxDistance = 100,
            rollOffMinDistance = 30,
            position = clone.Position
        })
    end)
end

function self.applySceneScreenShake(_) -- line: 583
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Vector3.new(0, -4, 0), {
        cycles = 16,
        duration = 2,
        magnitude = 0.8
    })
end

KnitClient.CreateController(self.new())

return nil
