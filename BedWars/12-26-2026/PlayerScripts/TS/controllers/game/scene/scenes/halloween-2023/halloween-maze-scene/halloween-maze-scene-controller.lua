-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, RandomUtil, AudioManager, WatchCharacter = out.AnimationUtil, out.RandomUtil, out.AudioManager, out.WatchCharacter
local WatchCollectionTag = out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Lighting, Players, ReplicatedStorage = services.CollectionService, services.Lighting, services.Players, services.ReplicatedStorage
local RunService, SoundService, TweenService, Workspace = services.RunService, services.SoundService, services.TweenService, services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ModelSkybox = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "viewport-portal-magic", "model-skybox", "model-skybox").ModelSkybox
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local MazeRoleName = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "types", "maze").MazeRoleName
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseSceneController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "base-scene-controller").BaseSceneController
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 42
        return "HalloweenMazeSceneController"
    end,
    __index = BaseSceneController
})

self.__index = self

function self.new(...) -- line: 48
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 52
    -- upvalues: Maid (copy), signal (copy), SceneKey (copy), BaseSceneController (copy)
    BaseSceneController.constructor(p1, SceneKey.HALLOWEEN_MAZE)
    p1.Name = "HalloweenMazeSceneController"
    p1.sceneMaid = Maid.new()
    p1.roleChanged = signal.new()
    p1.mazeEntryCutsceneComplete = signal.new()
    p1.lightingSetup = false
    p1.lightingSetupComplete = signal.new()
end

function self.KnitStart(p2) -- line: 61
    -- upvalues: BaseSceneController (copy)
    BaseSceneController.KnitStart(p2)
end

function self.onSceneLoadingScreenStart(p3) -- line: 64
    -- upvalues: KnitClient (copy), AnimationType (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.LARGE_FALL_1,
            AnimationType.LARGE_FALL_2,
            AnimationType.LARGE_FALL_3,
            AnimationType.RIFT_REVIVE
        },
        sounds = { GameSound.MAZE_FALL_INTO_CAVE }
    })
    p3:setupLighting()
    p3:setupAudioAmbience()
end

function self.onSceneStart(p4) -- line: 72
    -- upvalues: AnimationUtil (copy), AudioManager (copy), WatchCharacter (copy), WatchCollectionTag (copy), KnitClient2 (copy), InQuad (copy), default (copy), make (copy), scaleModel (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), ModelSkybox (copy), AnimationType (copy), GameAnimationUtil (copy), DamageType (copy), default3 (copy), GameSound (copy)
    if p4.sceneAssets == nil then
        default.Error("No scene assets for halloween maze scene")

        return nil
    end

    p4.keeper = ReplicatedStorage.Assets.Misc.GraveKeeper:Clone()
    p4.keeper.Parent = Workspace

    for _, descendant in p4.keeper:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 1
        end
    end

    p4.sceneMaid:GiveTask(function() -- line: 85
        -- upvalues: p4 (copy)
        local keeper = p4.keeper

        if keeper ~= nil then
            keeper:Destroy()
        end

        p4.keeper = nil
    end)

    local clone = p4.sceneAssets.Maze:Clone()

    clone.Name = "SmallMaze"
    clone.Parent = Workspace
    scaleModel(clone, 0.01)

    local SmallClonePositionPosition = p4.sceneAssets.SmallClonePosition.Position

    clone:PivotTo(CFrame.new(SmallClonePositionPosition))
    CollectionService:AddTag(p4.sceneAssets.SmallClonePosition, "MazeInteractionPart")
    p4.smallMaze = clone
    p4.bigMaze = p4.sceneAssets.Maze
    p4.sceneMaid:GiveTask(p4.mazeEntryCutsceneComplete:Connect(function() -- line: 101
        -- upvalues: clone (copy), make (copy)
        make("Highlight", {
            Enabled = true,
            FillTransparency = 0.5,
            OutlineTransparency = 0,
            DepthMode = Enum.HighlightDepthMode.Occluded,
            FillColor = Color3.fromRGB(0, 255, 238),
            OutlineColor = Color3.fromRGB(255, 255, 255)
        }).Parent = clone
    end))
    p4:checkMazeRole()
    p4.sceneMaid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("MazeRole"):Connect(function() -- line: 113
        -- upvalues: p4 (copy)
        p4:checkMazeRole()
    end))

    for _, child in clone.Finish:GetChildren() do
        if child:IsA("AudioPlayer") then
            child:Destroy()
        end
    end

    p4.sceneMaid:GiveTask(function() -- line: 122
        -- upvalues: p4 (copy)
        local smallMaze = p4.smallMaze

        if smallMaze ~= nil then
            smallMaze:Destroy()
        end

        p4.smallMaze = nil
    end)
    p4.sceneMaid:GiveTask(function() -- line: 129
        -- upvalues: p4 (copy)
        local bigMaze = p4.bigMaze

        if bigMaze ~= nil then
            bigMaze:Destroy()
        end

        p4.bigMaze = nil
    end)
    p4.skybox = ModelSkybox.new(SmallClonePositionPosition)
    p4.skybox.pos = p4.sceneAssets.Maze:GetPivot().Position
    p4.sceneMaid:GiveTask(function() -- line: 138
        -- upvalues: p4 (copy)
        local skybox = p4.skybox

        if skybox ~= nil then
            skybox:destroy()
        end
    end)
    p4.sceneMaid:GiveTask(WatchCharacter(function(_, p6) -- line: 144
        -- upvalues: p4 (copy)
        task.delay(5, function() -- line: 145
            -- upvalues: p6 (copy), p4 (copy)
            local skybox = p4.skybox

            if skybox ~= nil then
                skybox:trackCharacter(p6)
            end
        end)
    end))
    p4.sceneMaid:GiveTask(WatchCollectionTag("ActiveMazeBoss", function(p7) -- line: 152
        if p7:IsA("BasePart") then
            p7.Transparency = 1
        end
    end))
    default3.Client:WaitFor("PlayEntryCutscene"):andThen(function(p8) -- line: 157
        -- upvalues: p4 (copy)
        p4.sceneMaid:GiveTask(p8:Connect(function(p9) -- line: 158
            -- upvalues: p4 (copy)
            p4:playEntryCutscene(p9)
        end))
    end)
    default3.Client:WaitFor("ReappearInCaveAnimation"):andThen(function(p10) -- line: 162
        -- upvalues: p4 (copy), AnimationUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        p4.sceneMaid:GiveTask(p10:Connect(function(_) -- line: 163
            -- upvalues: AnimationUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
            AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.RIFT_REVIVE), {})
        end))
    end)
    default3.Client:WaitFor("StartEndMazeCutscene"):andThen(function(p12) -- line: 167
        -- upvalues: p4 (copy), default (copy), Workspace (copy)
        p4.sceneMaid:GiveTask(p12:Connect(function(_) -- line: 168
            -- upvalues: p4 (copy), default (copy), Workspace (copy)
            default.Debug("Starting end maze cutscene")
            p4:fade(function() -- line: 171
                -- upvalues: Workspace (copy)
                Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
                Workspace.CurrentCamera.CFrame = CFrame.lookAt(Vector3.new(48, 69.727, 84.603), (Vector3.new(88, 50.487, 46)))
            end)
            task.delay(3, function() -- line: 175
                -- upvalues: p4 (copy), Workspace (copy)
                p4:fade(function() -- line: 177
                    -- upvalues: Workspace (copy)
                    Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
                    Workspace.CurrentCamera.CFrame = CFrame.lookAt(Vector3.new(34, 68.639, 62), (Vector3.new(104, 58.374, 60)))
                end)
                task.delay(3, function() -- line: 181
                    -- upvalues: Workspace (copy)
                    Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
                end)
            end)
        end))
    end)
    default3.Client:WaitFor("GravekeeperDeath"):andThen(function(p14) -- line: 187
        -- upvalues: p4 (copy), AnimationUtil (copy), AudioManager (copy), KnitClient2 (copy), InQuad (copy), Players (copy), RunService (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), DamageType (copy), GameSound (copy)
        p4.sceneMaid:GiveTask(p14:Connect(function(p15) -- line: 188
            -- upvalues: p4 (copy), AnimationUtil (copy), AudioManager (copy), KnitClient2 (copy), InQuad (copy), Players (copy), RunService (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), DamageType (copy), GameSound (copy)
            if p4.keeper == nil then
                return nil
            end

            p4.keeper:PivotTo(p15.spot.CFrame)
            p4.keeper.Parent = Workspace

            for _, descendant in p4.keeper:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = 0
                end
            end

            local Humanoid = p4.keeper:FindFirstChild("Humanoid")

            if Humanoid ~= nil then
                Humanoid = Humanoid:FindFirstChild("Animator")
            end

            local v3 = GameAnimationUtil:getAssetId(AnimationType.KEEPER_SPAWN)
            local v4 = AnimationUtil:playAnimation(Humanoid, v3)

            AudioManager:playAudio(GameSound.KEEPER_SUMMON, {
                rollOffMaxDistance = 100,
                rollOffMinDistance = 30,
                position = p15.spot.CFrame.Position
            })

            local v5 = AudioManager:playAudio(GameSound.KEEPER_LOOP, {
                rollOffMaxDistance = 100,
                rollOffMinDistance = 30,
                position = p15.spot.CFrame.Position
            })
            local v6

            if p15.target == Players.LocalPlayer then
                v6 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
                    moveSpeedMultiplier = 0
                })
                RunService:BindToRenderStep("graveyardkeeper-death-vis", Enum.RenderPriority.Last.Value - 1, function() -- line: 223
                    -- upvalues: Players (copy)
                    local Character = Players.LocalPlayer.Character

                    if Character == nil then
                        return
                    end

                    local Descendants = Character:GetDescendants()

                    local function v7(p16) -- line: 227
                        if p16:IsA("BasePart") then
                            p16.LocalTransparencyModifier = 0
                        end
                    end

                    for v8, v9 in Descendants do
                        local _ = v8 - 1

                        if v9:IsA("BasePart") then
                            v9.LocalTransparencyModifier = 0
                        end
                    end
                end)
                Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
                task.spawn(function() -- line: 239
                    -- upvalues: p15 (copy), RunService (copy), Workspace (copy)
                    RunService.Heartbeat:Wait()

                    local _CFrame = CFrame
                    local v10 = p15.spot.Position + Vector3.new(0, 6, -15)
                    local spotPosition = p15.spot.Position

                    Workspace.CurrentCamera.CFrame = _CFrame.lookAt(v10, spotPosition + Vector3.new(0, 6, 0))
                end)
            end

            if not v4 or v4 == nil then
                return
            end

            v4.Stopped:Connect(function() -- line: 253
                -- upvalues: p15 (copy), Humanoid (ref), v5 (copy), v6 (ref), p4 (copy), AnimationUtil (copy), AudioManager (copy), KnitClient2 (copy), InQuad (copy), Players (copy), RunService (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), DamageType (copy), GameSound (copy)
                local KEEPER_ATTACK = AnimationType.KEEPER_ATTACK
                local v11 = AnimationUtil:playAnimation(Humanoid, GameAnimationUtil:getAssetId(KEEPER_ATTACK))
                local connection

                connection = RunService.Heartbeat:Connect(function() -- line: 256
                    -- upvalues: v11 (copy), connection (ref), p15 (copy), v6 (ref), AudioManager (copy), KnitClient2 (copy), Players (copy), DamageType (copy), GameSound (copy)
                    if not v11 then
                        connection:Disconnect()

                        return
                    end

                    local v12 = v11

                    if v11 ~= nil then
                        v12 = v11.TimePosition
                    end

                    local v13 = v11

                    if v11 ~= nil then
                        v13 = v11.Length
                    end

                    if v13 * 0.1 < v12 then
                        connection:Disconnect()

                        if v6 ~= nil then
                            v6.Destroy()
                        end

                        AudioManager:playAudio(GameSound.KEEPER_ATTACK, {
                            rollOffMaxDistance = 100,
                            volumeMultiplier = 1.5,
                            rollOffMinDistance = 30,
                            position = p15.spot.CFrame.Position
                        })

                        if p15.target == Players.LocalPlayer then
                            KnitClient2.Controllers.DamageController:requestSelfDeath(DamageType.SWORD)
                        end
                    end
                end)

                if v11 ~= nil then
                    v11.Stopped:Connect(function() -- line: 287
                        -- upvalues: p15 (copy), Humanoid (ref), v5 (copy), p4 (copy), AnimationUtil (copy), InQuad (copy), RunService (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy)
                        AnimationUtil:playAnimation(Humanoid, GameAnimationUtil:getAssetId(AnimationType.KEEPER_IDLE))
                        task.delay(1.5, function() -- line: 289
                            -- upvalues: p15 (copy), v5 (copy), p4 (copy), InQuad (copy), RunService (copy), Workspace (copy), default2 (copy)
                            default2(1, InQuad, function(p17) -- line: 290
                                -- upvalues: p4 (copy)
                                local keeper = p4.keeper

                                if keeper ~= nil then
                                    keeper:PivotTo(CFrame.new(p17))
                                end
                            end, p15.spot.Position, p15.spot.Position + Vector3.new(0, -20, 0)):Wait()

                            if v5 ~= nil then
                                v5:Stop()
                            end

                            if p4.keeper then
                                for _, descendant in p4.keeper:GetDescendants() do
                                    if descendant:IsA("BasePart") then
                                        descendant.LocalTransparencyModifier = 1
                                    end
                                end
                            end

                            Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
                            RunService:UnbindFromRenderStep("graveyardkeeper-death-vis")
                        end)
                    end)
                end
            end)
        end))
    end)
end

function self.onSceneShutdown(p18) -- line: 323
    p18.sceneMaid:DoCleaning()
end

function self.fade(_, p20) -- line: 326
    -- upvalues: InQuad (copy), make (copy), Lighting (copy), default2 (copy)
    local v15 = Lighting:FindFirstChildOfClass("ColorCorrectionEffect") or make("ColorCorrectionEffect", {
        Parent = Lighting
    })

    default2(0.5, InQuad, function(p21) -- line: 330
        -- upvalues: v15 (copy)
        v15.TintColor = p21
    end, Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0)):Wait()
    p20()
    default2(0.5, InQuad, function(p22) -- line: 334
        -- upvalues: v15 (copy)
        v15.TintColor = p22
    end, Color3.fromRGB(0, 0, 0), Color3.fromRGB(255, 255, 255)):Wait()
end

function self.checkMazeRole(p23) -- line: 338
    -- upvalues: Players (copy), MazeRoleName (copy)
    local MazeRole = Players.LocalPlayer:GetAttribute("MazeRole")

    if MazeRole ~= nil then
        p23.mazeEntryCutsceneComplete:Connect(function() -- line: 341
            -- upvalues: p23 (copy), MazeRole (copy), MazeRoleName (copy)
            if MazeRole == MazeRoleName.ILLUMINATOR then
                task.spawn(function() -- line: 354
                    -- upvalues: p23 (copy)
                    if p23.bigMaze then
                        for _, descendant in p23.bigMaze:GetDescendants() do
                            if descendant:IsA("BasePart") then
                                descendant.Transparency = 1
                                task.wait()
                            end
                        end
                    end
                end)
            else
                task.spawn(function() -- line: 343
                    -- upvalues: p23 (copy)
                    if p23.smallMaze then
                        for _, descendant in p23.smallMaze:GetDescendants() do
                            if descendant:IsA("BasePart") then
                                descendant.Transparency = 1
                                task.wait()
                            end
                        end
                    end
                end)
            end
        end)
    end

    if MazeRole ~= nil then
        p23.roleChanged:Fire(MazeRole)
    end
end

function self.setupLighting(p24) -- line: 371
    -- upvalues: KnitClient2 (copy), make (copy), Lighting (copy), images (copy)
    p24.sceneMaid:GiveTask(KnitClient2.Controllers.LightingController.skyModifier:addModifier(100, {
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
    p24.sceneMaid:GiveTask(KnitClient2.Controllers.LightingController.lightingModifier:addModifier(100, {
        Brightness = 0.1,
        ClockTime = 14,
        GeographicLatitude = -30,
        Ambient = Color3.fromRGB(69, 65, 76),
        ColorShift_Bottom = Color3.fromRGB(127, 71, 71),
        ColorShift_Top = Color3.fromRGB(131, 115, 177),
        OutdoorAmbient = Color3.fromRGB(61, 65, 76)
    }))
    p24.sceneMaid:GiveTask(KnitClient2.Controllers.LightingController:getAtmosphereModifier():addModifier(100, {
        Density = 0.48,
        Offset = 0,
        Glare = 1,
        Haze = 10,
        Color = Color3.fromRGB(54, 53, 65),
        Decay = Color3.fromRGB(34, 45, 47)
    }))
    p24.sceneMaid:GiveTask(KnitClient2.Controllers.LightingController.sunRayModifier:addModifier(100, {
        Intensity = 0.005,
        Spread = 0.4,
        Enabled = false
    }))
    p24.sceneMaid:GiveTask(KnitClient2.Controllers.LightingController.colorCorrectionModifier:addModifier(100, {
        Brightness = -0.05,
        Contrast = 0.1,
        Saturation = -0.05,
        TintColor = Color3.fromRGB(255, 255, 255)
    }))
    p24.sceneMaid:GiveTask(KnitClient2.Controllers.LightingController.skyModifier:addModifier(100, {
        CelestialBodiesShown = false
    }))
    p24.sceneMaid:GiveTask(make("DepthOfFieldEffect", {
        Name = "HalloweenMazeDepthOfField",
        FarIntensity = 0.75,
        FocusDistance = 20,
        InFocusRadius = 20,
        NearIntensity = 0,
        Parent = Lighting
    }))
    p24.lightingSetup = true
    p24.lightingSetupComplete:Fire()
end

function self.setupAudioAmbience(p25) -- line: 429
    -- upvalues: AudioManager (copy), KnitClient2 (copy), SoundService (copy), GameSound (copy)
    p25.sceneMaid:GiveTask(KnitClient2.Controllers.FootstepsController.footstepModifier:addModifier({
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

    local AmbientReverb = SoundService.AmbientReverb

    SoundService.AmbientReverb = Enum.ReverbType.StoneRoom
    p25.sceneMaid:GiveTask(function() -- line: 440
        -- upvalues: AmbientReverb (copy), SoundService (copy)
        SoundService.AmbientReverb = AmbientReverb
    end)

    local v16 = AudioManager:playAudio(GameSound.CAVE_AMBIENCE, {
        looped = true
    })

    p25.sceneMaid:GiveTask(function() -- line: 446
        -- upvalues: v16 (copy)
        if v16 ~= nil then
            v16:Stop()
        end
    end)
end

function self.playEntryCutscene(p26, p27) -- line: 453
    -- upvalues: RandomUtil (copy), AudioManager (copy), default (copy), Maid (copy), Players (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if not (CurrentCamera and p26.sceneAssets) then
        return nil
    end

    local v17 = Maid.new()
    local illuminators = p27.illuminators

    local function v18(p28) -- line: 462
        -- upvalues: v17 (copy), Players (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p28)

        if PlayerByUserId ~= nil then
            PlayerByUserId = PlayerByUserId.Character
        end

        if not PlayerByUserId then
            return nil
        end

        for v19, descendant in (PlayerByUserId:GetDescendants()) do
            local _ = v19 - 1

            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 1
                v17:GiveTask(function() -- line: 476
                    -- upvalues: descendant (copy)
                    descendant.LocalTransparencyModifier = 0
                end)
            end
        end
    end

    for v20, v21 in illuminators do
        v18(v21, v20 - 1, illuminators)
    end

    local CameraType, _CFrame, FieldOfView = CurrentCamera.CameraType, CurrentCamera.CFrame, CurrentCamera.FieldOfView

    CurrentCamera.CameraType = Enum.CameraType.Scriptable

    local MazeControllerFallingCam, MiniMazeZoomCam = p26.sceneAssets.EntryCutscene.MazeControllerFallingCam, p26.sceneAssets.EntryCutscene.MiniMazeZoomCam
    local t4 = {
        AnimationType.LARGE_FALL_1,
        AnimationType.LARGE_FALL_2,
        AnimationType.LARGE_FALL_3
    }

    local function v22(p29, p30) -- line: 496
        -- upvalues: v17 (copy), t4 (copy), RandomUtil (copy), AudioManager (copy), default (copy), Maid (copy), Workspace (copy), GameAnimationUtil (copy), GameSound (copy)
        local v23 = Maid.new()

        p29.Archivable = true
        v23:GiveTask(function() -- line: 500
            -- upvalues: p29 (copy)
            p29.Archivable = false
        end)

        local clone = p29:Clone()

        if clone.PrimaryPart then
            clone.PrimaryPart.Anchored = false
            clone.PrimaryPart.CanCollide = false
        end

        local Descendants = clone:GetDescendants()

        local function v24(p31) -- line: 510
            if p31:IsA("BasePart") then
                p31.LocalTransparencyModifier = 1
            end
        end

        for v25, v26 in Descendants do
            local _ = v25 - 1

            if v26:IsA("BasePart") then
                v26.LocalTransparencyModifier = 1
            end
        end

        local _CFrame = CFrame
        local Position, Position2 = clone:GetPrimaryPartCFrame().Position, clone:GetPrimaryPartCFrame().Position

        p30 = p30 or Vector3.new(0, 0, -5)
        clone:PivotTo(_CFrame.lookAt(Position, Position2 + p30))
        clone.Parent = Workspace
        v23:GiveTask(clone)

        local v28 = clone:WaitForChild("Humanoid", 5)

        if not v28 then
            default.Warn("HalloweenMazeSceneController: \"Humanoid\" did not appear under " .. clone:GetFullName())
            v23:DoCleaning()

            return v23
        end

        local v29 = v28:WaitForChild("Animator", 5)

        if not v29 then
            default.Warn("HalloweenMazeSceneController: \"Animator\" did not appear under " .. v28:GetFullName())
            v23:DoCleaning()

            return v23
        end

        v29:LoadAnimation(GameAnimationUtil:getAnimation(RandomUtil.fromList(unpack(t4)))):Play()
        task.delay(0.2, function() -- line: 542
            -- upvalues: clone (copy)
            local Descendants = clone:GetDescendants()

            local function v30(p32) -- line: 544
                if p32:IsA("BasePart") then
                    p32.LocalTransparencyModifier = 0
                end
            end

            for v31, v32 in Descendants do
                local _ = v31 - 1

                if v32:IsA("BasePart") then
                    v32.LocalTransparencyModifier = 0
                end
            end
        end)
        task.delay(0.5, function() -- line: 553
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.MAZE_FALL_INTO_CAVE, {
                volumeMultiplier = 0.8
            })
        end)
        v17:GiveTask(v23)

        return v23
    end

    task.spawn(function() -- line: 561
        -- upvalues: p26 (copy), p27 (copy), CurrentCamera (copy), v17 (copy), CameraType (copy), _CFrame (copy), FieldOfView (copy), MazeControllerFallingCam (copy), MiniMazeZoomCam (copy), v22 (copy), Players (copy), TweenService (copy)
        if not p26.lightingSetup then
            p26.lightingSetupComplete:Wait()
        end

        CurrentCamera.CFrame = MazeControllerFallingCam.CFrame
        task.wait(3)

        for v33, v34 in p27.illuminators do
            local _ = v33 - 1
            local PlayerByUserId = Players:GetPlayerByUserId(v34)
            local v35 = not PlayerByUserId

            if not v35 then
                v35 = not (if PlayerByUserId == nil then PlayerByUserId else PlayerByUserId.Character)
            end

            if not v35 then
                v22(PlayerByUserId.Character, (Vector3.new(5, 0, 0)))
                task.wait(1)
            end
        end

        task.wait(2)

        local v36 = TweenService:Create(CurrentCamera, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            CFrame = MiniMazeZoomCam.CFrame
        })

        v36:Play()
        TweenService:Create(CurrentCamera, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            FieldOfView = 60
        }):Play()
        p26.sceneMaid:GiveTask(v36.Completed:Connect(function() -- line: 598
            -- upvalues: p26 (copy), CurrentCamera (copy), v17 (copy), CameraType (copy), _CFrame (copy), FieldOfView (copy)
            task.wait(5)
            print("RESTORING CAMERA: " .. tostring(CameraType))
            CurrentCamera.CameraType = CameraType
            CurrentCamera.CFrame = _CFrame
            CurrentCamera.FieldOfView = FieldOfView
            p26.mazeEntryCutsceneComplete:Fire()
            p26:fade(function() -- line: 605
                -- upvalues: v17 (copy)
                v17:DoCleaning()
            end)
        end))
    end)
end

KnitClient.CreateController(self.new())

return nil
