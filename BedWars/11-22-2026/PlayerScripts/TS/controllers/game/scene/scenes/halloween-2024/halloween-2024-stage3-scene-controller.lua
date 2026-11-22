-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnnouncementVariant, ColorUtil, GameQueryUtil, AudioManager = out.AnnouncementVariant, out.ColorUtil, out.GameQueryUtil, out.AudioManager
local WatchCollectionTag = out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2, Promise, Signal = src.KnitClient, src.KnitClient, src.Promise, src.Signal
local PingType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ping", "ping-type").PingType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutCubic, OutQuint = v1.Linear, v1.OutCubic, v1.OutQuint
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local SoundService, TweenService, UserInputService, Workspace = services.SoundService, services.TweenService, services.UserInputService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local FadeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "fade", "fade-util").FadeUtil
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "constants", "halloween-2024-scene-constants")
local Halloween2024BossAction, Halloween2024BossConfigs = v2.Halloween2024BossAction, v2.Halloween2024BossConfigs
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local ImageOverlay = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "effect", "ui", "image-overlay").ImageOverlay
local WebEscapeMeter = RuntimeLib.import(script, script.Parent, "ui", "web-escape-meter").WebEscapeMeter
local BaseSceneController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-scene-controller").BaseSceneController
local HW_STAGE_3_ENVIRONMENT = RuntimeLib.import(script, script.Parent, "environments", "stage-3-environment").HW_STAGE_3_ENVIRONMENT
local b44cff = Color3.fromHex("b44cff")
local ff3b3b = Color3.fromHex("ff3b3b")
local v3 = Color3.fromHex("7dff3a")
local v4 = Color3.fromRGB(255, 41, 0)

local function makeFloorDisc(p1, p2, p3, p4) -- line: 69
    -- upvalues: make (copy), Workspace (copy)
    local t1 = {
        Shape = Enum.PartType.Cylinder,
        Size = Vector3.new(1, p2 * 2, p2 * 2)
    }

    t1.CFrame = CFrame.new(p1 + Vector3.new(0, 0.1, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
    t1.Material = p4
    t1.Color = p3
    t1.Transparency = 0.3
    t1.Anchored = true
    t1.CanCollide = false
    t1.CanQuery = false
    t1.CanTouch = false
    t1.CastShadow = false
    t1.Parent = Workspace

    return make("Part", t1)
end

local function puffDust(p5, p6) -- line: 92
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local v7 = p6 ~= nil and p6
    local clone = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

    clone:PivotTo(CFrame.new(p5) * CFrame.Angles(v7 and 3.141592653589793 or 0, 0, 0))
    clone.Parent = Workspace

    local v10 = EffectUtil:enableInstanceEffect(clone)

    task.delay(0.4, function() -- line: 103
        -- upvalues: v10 (copy)
        return v10:DoCleaning()
    end)
    task.delay(2, function() -- line: 106
        -- upvalues: clone (copy)
        return clone:Destroy()
    end)
end

local function dropCeilingDebris(p7) -- line: 111
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), puffDust (copy)
    local v11 = RaycastParams.new()

    v11.FilterType = Enum.RaycastFilterType.Include
    v11.FilterDescendantsInstances = { Workspace.Terrain }

    local v12 = Workspace:Raycast(p7 + Vector3.new(0, 5, 0), Vector3.new(0, 150, 0), v11)

    if not v12 then
        return nil
    end

    puffDust(v12.Position, true)

    local clone = ReplicatedStorage.Assets.Effects.FallingRockEffect:Clone()
    local Position = v12.Position

    clone:PivotTo(CFrame.new(Position - Vector3.new(0, 6, 0)))
    clone.Parent = Workspace

    for _, child in clone:GetChildren() do
        if child:IsA("BasePart") then
            child.Anchored = false
        end
    end

    task.delay(3, function() -- line: 134
        -- upvalues: clone (copy)
        return clone:Destroy()
    end)
end

local t2 = {
    Dust = true,
    DustUp = true,
    DustOuter = true,
    Rocks1 = true,
    Rocks2 = true
}

local function crashStalactite(p8, p9) -- line: 147
    -- upvalues: AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy), t2 (copy)
    AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_ROCK_CRUMBLE, {
        rollOffMaxDistance = 300,
        position = p8
    })
    AudioManager:playAudio(if math.random() < 0.5 then GameSound.CAVE_DEBRIS_IMPACT_1 else GameSound.CAVE_DEBRIS_IMPACT_2, {
        rollOffMinDistance = 40,
        rollOffMaxDistance = 300,
        position = p8
    })

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame.Position
    end

    if CurrentCamera == nil then
        CurrentCamera = Vector3.new(0, 0, 0)
    end

    KnitClient2.Controllers.ScreenShakeController:shake(CurrentCamera, Vector3.new(0, -1, 0), {
        cycles = 4,
        duration = 0.4,
        magnitude = p9
    })

    local clone = ReplicatedStorage.Assets.Effects.GolemBossGroundSlam:Clone()

    for _, descendant in clone:GetDescendants() do
        local ParticleEmitter = descendant:IsA("ParticleEmitter")

        ParticleEmitter = ParticleEmitter and t2[descendant.Name] == nil

        if ParticleEmitter then
            descendant:Destroy()
        end
    end

    clone.Position = p8
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 4
    })

    local clone2 = ReplicatedStorage.Assets.Effects.WizardImpact.Crack:Clone()

    clone2.Size = Vector3.new(18, clone2.Size.Y, 18)

    local v15 = Vector3.new(0, clone2.Size.Y / 2 + 0.1, 0)

    clone2.CFrame = CFrame.new(p8 + v15)
    clone2.Anchored = true
    clone2.CanCollide = false
    clone2.CanQuery = false
    clone2.CanTouch = false
    clone2.Parent = Workspace

    local SurfaceGui = clone2.SurfaceGui

    SurfaceGui.Brightness = 1
    SurfaceGui.LightInfluence = 1
    SurfaceGui.ImageLabel.UIGradient:Destroy()
    SurfaceGui.ImageLabel.ImageColor3 = Color3.fromRGB(45, 40, 38)
    task.delay(4, function() -- line: 205
        -- upvalues: clone2 (copy), SurfaceGui (copy), TweenService (copy)
        TweenService:Create(SurfaceGui.ImageLabel, TweenInfo.new(1.5), {
            ImageTransparency = 1
        }):Play()
        task.delay(1.5, function() -- line: 209
            -- upvalues: clone2 (copy)
            return clone2:Destroy()
        end)
    end)
end

local function playWebCone(p10, p11, p12, p13, p14, p15) -- line: 219
    -- upvalues: Maid (copy), make (copy), RunService (copy), TweenService (copy), Workspace (copy)
    local v16 = Maid.new()
    local v17 = p10 + p12 * p14
    local v18 = p14 + 1
    local v19 = CFrame.new(v17, p10 + p12 * v18)
    local v20 = CFrame.new(p11.WorldPosition, v19.Position)
    local v21 = CFrame.new(p10 + Vector3.new(0, 1, 0), v19.Position + Vector3.new(0, 1, 0))
    local v22 = make("Part", {
        Name = "indicatorBasePart",
        Size = Vector3.new(1, 1, 1),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        Parent = Workspace,
        CFrame = v21
    })

    v16:GiveTask(v22)

    local v23 = make("Part", {
        Name = "indicatorPart",
        Size = Vector3.new(1, 1, 1),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        Parent = Workspace,
        CFrame = v21
    })

    v16:GiveTask(v23)

    local v24 = make("Beam", {
        FaceCamera = false,
        Width1 = 0,
        TextureSpeed = 0,
        Parent = v22,
        Attachment0 = make("Attachment", {
            Orientation = Vector3.new(0, 0, 90),
            Parent = v22
        }),
        Attachment1 = make("Attachment", {
            Orientation = Vector3.new(0, 0, 90),
            Parent = v23
        }),
        Color = ColorSequence.new(Color3.fromRGB(255, 100, 100)),
        TextureMode = Enum.TextureMode.Stretch,
        Transparency = NumberSequence.new(0.25)
    })
    local v25 = table.create(7, 0)

    local function v26(_, p17) -- line: 273
        -- upvalues: p10 (copy), p11 (copy), p12 (copy), p13 (copy), p14 (copy), v16 (copy), v20 (copy), make (copy), Workspace (copy)
        local v27 = -p13 + p17 / 6 * p13 * 2
        local v29 = p10 + CFrame.Angles(0, math.rad(v27), 0):VectorToWorldSpace(p12) * (p14 * (0.8 + math.random() * 0.2))
        local v30 = make("Part", {
            Name = "WebStrandTip",
            Size = Vector3.new(1, 1, 1),
            Transparency = 1,
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            CFrame = v20,
            Parent = Workspace
        })

        v16:GiveTask(v30)
        make("Beam", {
            FaceCamera = true,
            Width0 = 0.35,
            Width1 = 0.15,
            Segments = 12,
            LightEmission = 0.2,
            Attachment0 = make("Attachment", {
                Parent = v30
            }),
            Attachment1 = p11,
            CurveSize0 = math.random(-4, 4),
            Color = ColorSequence.new(Color3.fromRGB(240, 240, 240)),
            Transparency = NumberSequence.new(0.15),
            Parent = v30
        })

        return {
            tip = v30,
            tipPosition = v29
        }
    end

    local v31 = table.create(#v25)

    for v32, v33 in v25 do
        v31[v32] = v26(v33, v32 - 1, v25)
    end

    local v34 = TweenInfo.new(p15, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)

    TweenService:Create(v23, v34, {
        CFrame = v19 + Vector3.new(0, 1, 0)
    }):Play()
    TweenService:Create(v24, v34, {
        Width1 = math.tan((math.rad(p13))) * p14 * 2
    }):Play()
    task.delay(math.max(p15 - 1, 0), function() -- line: 328
        -- upvalues: p15 (copy), v16 (copy), v24 (copy), v31 (copy), RunService (copy), TweenService (copy)
        local elapsed = os.clock()
        local v37 = math.min(p15, 1)

        v16:GiveTask(RunService.Heartbeat:Connect(function() -- line: 331
            -- upvalues: elapsed (copy), v37 (copy), v24 (copy)
            v24.Transparency = NumberSequence.new((math.min((os.clock() - elapsed) / v37, 1)))
        end))

        local function v39(p18, p19) -- line: 334
            -- upvalues: TweenService (copy)
            local tip, tipPosition = p18.tip, p18.tipPosition

            task.delay(p19 * 0.03, function() -- line: 337
                -- upvalues: tip (copy), tipPosition (copy), TweenService (copy)
                TweenService:Create(tip, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = CFrame.new(tipPosition)
                }):Play()
            end)
        end

        for v40, v41 in v31 do
            local v42 = v40 - 1
            local tip, tipPosition = v41.tip, v41.tipPosition

            task.delay(v42 * 0.03, function() -- line: 337
                -- upvalues: tip (copy), tipPosition (copy), TweenService (copy)
                TweenService:Create(tip, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = CFrame.new(tipPosition)
                }):Play()
            end)
        end
    end)
    task.delay(p15, function() -- line: 348
        -- upvalues: v20 (copy), v31 (copy), TweenService (copy)
        for _, v43 in v31 do
            TweenService:Create(v43.tip, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                CFrame = v20
            }):Play()
        end
    end)
    task.delay(p15 + 1, function() -- line: 356
        -- upvalues: v16 (copy)
        return v16:DoCleaning()
    end)
end

local function fillCaveWithDust(p20, p21) -- line: 361
    -- upvalues: make (copy), ReplicatedStorage (copy), Workspace (copy)
    local Dust = ReplicatedStorage.Assets.Effects.GolemBossGroundSlam:FindFirstChild("Dust")

    if not (if Dust == nil then Dust else Dust:IsA("ParticleEmitter")) then
        return nil
    end

    local t4 = {
        Name = "CaveDust",
        Size = Vector3.new(260, 1, 260)
    }

    t4.Position = p20 + Vector3.new(0, 40, 0)
    t4.Transparency = 1
    t4.Anchored = true
    t4.CanCollide = false
    t4.CanQuery = false
    t4.CanTouch = false
    t4.Parent = Workspace

    local v44 = make("Part", t4)
    local clone = Dust:Clone()

    clone.EmissionDirection = Enum.NormalId.Bottom
    clone.Shape = Enum.ParticleEmitterShape.Box
    clone.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    clone.Rate = 80
    clone.Lifetime = NumberRange.new(5, 8)
    clone.Speed = NumberRange.new(3, 6)
    clone.Acceleration = Vector3.new(0, -1, 0)
    clone.Size = NumberSequence.new(1.5)
    clone.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0.75),
        NumberSequenceKeypoint.new(1, 1)
    })
    clone.Enabled = true
    clone.Parent = v44
    task.delay(p21, function() -- line: 399
        -- upvalues: v44 (copy), clone (copy)
        clone.Enabled = false
        task.delay(8, function() -- line: 401
            -- upvalues: v44 (copy)
            return v44:Destroy()
        end)
    end)
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 410
        return "Halloween2024Stage3SceneController"
    end,
    __index = BaseSceneController
})

self.__index = self

function self.new(...) -- line: 416
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p22) -- line: 420
    -- upvalues: Maid (copy), SceneKey (copy), BaseSceneController (copy)
    BaseSceneController.constructor(p22, SceneKey.HALLOWEEN_2024_STAGE_3)
    p22.Name = "Halloween2024Stage3Scene"
    p22.sceneMaid = Maid.new()
    p22.musicTracks = {}
    p22.caveAmbience = nil
end

function self.KnitStart(p23) -- line: 427
    -- upvalues: BaseSceneController (copy)
    BaseSceneController.KnitStart(p23)
end

function self.onSceneLoadingScreenStart(_) -- line: 430
    -- upvalues: KnitClient (copy), AnimationType (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.LARGE_FALL_1,
            AnimationType.SPIDER_QUEEN_LANDING,
            AnimationType.SPIDER_QUEEN_IDLE,
            AnimationType.SPIDER_QUEEN_WEB_CAST_SKY,
            AnimationType.SPIDER_QUEEN_WEB_SPRAY,
            AnimationType.SWORD_SWING_1,
            AnimationType.SWORD_SWING_2,
            AnimationType.HEAVENLY_SWORD_CHARGE
        },
        sounds = {
            GameSound.SPIDER_QUEEN_BOSS_MUSIC,
            GameSound.LIGHT_SWORD_ATTACK,
            GameSound.INFERNAL_SWORD_ATTACK
        }
    })
end

function self.onSceneStart(p25) -- line: 436
    -- upvalues: Flamework (copy), BedWarsAudioBuses (copy), default (copy), ColorUtil (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), Signal (copy), Linear (copy), Maid (copy), src2 (copy), Players (copy), TweenService (copy), Workspace (copy), default2 (copy), FadeUtil (copy), EntityDamageEventZap (copy), BedwarsAppIds (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsImageId (copy), MonsterType (copy), default3 (copy), Halloween2024BossConfigs (copy), GameSound (copy), ImageOverlay (copy), v4 (copy)
    p25:setupEnvironment()
    p25:setupAudioAmbience()
    p25:listenForBossActions()
    p25:watchEggSacs()
    p25:watchVenomPools()

    if Workspace.CurrentCamera then
        Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end

    p25.localPlayerStunnedSignal = Signal.new()
    p25.stunnedMaid = Maid.new()
    p25.stunnedPlayersMaid = {}
    p25.localPlayerStunnedSignal:Connect(function(p26) -- line: 448
        -- upvalues: p25 (copy), default (copy), AudioManager (copy), src2 (copy), Players (copy), BedwarsImageId (copy), Halloween2024BossConfigs (copy), GameSound (copy), ImageOverlay (copy)
        if not (p26 and p25.stunnedMaid) then
            local stunnedMaid = p25.stunnedMaid

            if stunnedMaid ~= nil then
                stunnedMaid:DoCleaning()
            end
        else
            local v47 = p25:disableLocalPlayerActions()

            p25.stunnedMaid:GiveTask(v47)

            local v48 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if not v48 then
                default.Warn("Halloween2024Stage3SceneController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

                return nil
            end

            local v49 = src2.mount(src2.createElement(ImageOverlay, {
                FrameTransparency = 0.5,
                Image = BedwarsImageId.COB_WEB_FRAME,
                FadeOutDelay = Halloween2024BossConfigs.WEB_PULL_DURATION - 1
            }), v48)

            AudioManager:playAudio(GameSound.LASSO_HIT)
            p25.stunnedMaid:GiveTask(function() -- line: 463
                -- upvalues: v49 (copy), src2 (copy)
                src2.unmount(v49)
            end)
            p25.stunnedMaid:GiveTask(p25:watchWebEscape(v48))
        end
    end)
    p25.sceneMaid:GiveTask(default3.Client:GetNamespace("Halloween2024Remotes"):Get("EnteredBossFight"):Connect(function() -- line: 474
        -- upvalues: p25 (copy), AudioManager (copy), FadeUtil (copy), GameSound (copy)
        if p25.caveAmbience then
            p25.caveAmbience:Stop()
            p25.caveAmbience:Destroy()
        end

        FadeUtil:fade(0.1, 0.5, 0.3)
        AudioManager:playAudio(GameSound.WEREWOLF_HEARTBEAT, {
            volumeMultiplier = 5
        })
    end))
    p25.sceneMaid:GiveTask(WatchCollectionTag("SpiderBoss", function(p27) -- line: 485
        -- upvalues: p25 (copy), BedWarsAudioBuses (copy), default (copy), ColorUtil (copy), AudioManager (copy), KnitClient2 (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
        local v50 = AudioManager:playAudioPlayer(GameSound.HALLOWEEN_BOSS_AMBIENT_LOOP, {
            fadeInTime = 10,
            looped = true,
            volumeMultiplier = 0.55
        })

        if v50 then
            table.insert(p25.musicTracks, v50)
        end

        local v51 = AudioManager:playAudioPlayer(GameSound.SPIDER_QUEEN_BOSS_MUSIC, {
            fadeInTime = 6,
            looped = true,
            bus = BedWarsAudioBuses.MATCH_MUSIC
        })

        if v51 then
            table.insert(p25.musicTracks, v51)
        end

        local v52 = EntityUtil:getEntity(p27)

        p25:delayForScene(1.5, function() -- line: 504
            -- upvalues: v52 (copy), ColorUtil (copy), KnitClient2 (copy)
            if v52 then
                KnitClient2.Controllers.BossBarController:mountEntityBossBar(v52, {
                    DisplayName = "Spider Queen",
                    Gradient = ColorSequence.new(ColorUtil.hexColor(14695102), ColorUtil.hexColor(16283135))
                })
            end
        end)

        local v53 = p27:WaitForChild("Humanoid", 5)

        if not v53 then
            default.Warn("Halloween2024Stage3SceneController: \"Humanoid\" did not appear under " .. p27:GetFullName())

            return nil
        end

        local v54 = v53:WaitForChild("Animator", 5)

        if v54 then
            local v55 = GameAnimationUtil:playAnimation(v54, AnimationType.SPIDER_QUEEN_IDLE, {
                looped = true
            })

            if v55 then
                v55.Priority = Enum.AnimationPriority.Idle
            end

            GameAnimationUtil:playAnimation(v54, AnimationType.LARGE_FALL_1, {
                looped = false
            })
            task.delay(0.45, function() -- line: 531
                -- upvalues: p27 (copy), v52 (copy), AudioManager (copy), GameSound (copy)
                if not v52 then
                    return
                end

                local BLOCK_KICKER_KIT_STOMP = GameSound.BLOCK_KICKER_KIT_STOMP
                local BasePart = p27:FindFirstChildWhichIsA("BasePart")

                if BasePart ~= nil then
                    BasePart = BasePart.Position
                end

                local t8 = {
                    position = BasePart,
                    volumeMultiplier = 3,
                    rollOffMaxDistance = 400,
                    rollOffMinDistance = 60
                }

                t8.looped = false
                AudioManager:playAudio(BLOCK_KICKER_KIT_STOMP, t8)
            end)

            return
        end

        default.Warn("Halloween2024Stage3SceneController: \"Animator\" did not appear under " .. v53:GetFullName())

        return nil
    end))

    local clone

    p25.sceneMaid:GiveTask(function() -- line: 551
        -- upvalues: clone (ref)
        local v56 = clone

        if v56 ~= nil then
            v56 = v56:Destroy()
        end

        return v56
    end)

    local v57

    p25.sceneMaid:GiveTask(EntityDamageEventZap.On(function(p28, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 559
        -- upvalues: p25 (copy), clone (ref), v57 (ref), MonsterType (copy)
        if p28:GetAttribute("MonsterType") ~= MonsterType.HALLOWEEN_SPIDER_BOSS then
            return nil
        end

        local v58 = p25:getBossModel()

        if v58 ~= nil then
            v58 = v58:GetPivot()
        end

        v57 = v58

        local v59 = clone

        if v59 then
            local v60 = clone

            if v60 ~= nil then
                v60 = v60.Name
            end

            v59 = v60 == p28.Name
        end

        if v59 then
            return nil
        end

        clone = p28:Clone()
    end))
    p25.sceneMaid:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p42) -- line: 582
        -- upvalues: p25 (copy), clone (ref), v57 (ref), Flamework (copy), AudioManager (copy), Workspace (copy), BedwarsAppIds (copy), AnimationType (copy), GameAnimationUtil (copy), MonsterType (copy), GameSound (copy)
        if p42.entityInstance:GetAttribute("MonsterType") ~= MonsterType.HALLOWEEN_SPIDER_BOSS or not clone then
            return nil
        end

        if v57 then
            clone:PivotTo(v57)
        end

        clone.Parent = Workspace
        p25:disableMusic()
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.BOSS_BAR)

        local Humanoid = clone:FindFirstChild("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid:FindFirstChild("Animator")
        end

        if Humanoid then
            GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_IDLE, {
                fadeInTime = 0.02
            })

            local v62 = GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_DEATH, {
                looped = false
            })

            if v62 ~= nil then
                v62.Stopped:Connect(function() -- line: 610
                    -- upvalues: clone (ref)
                    local clone2 = clone

                    if clone2 ~= nil then
                        clone2:Destroy()
                    end
                end)
            end
        end

        AudioManager:playAudio(GameSound.DEATH_FINAL, {
            volumeMultiplier = 5
        })
        AudioManager:playAudio(GameSound.SPIDER_QUEEN_BOSS_DEATH)
    end))
    p25.sceneMaid:GiveTask(default3.Client:Get("SpiderQueenSlash"):Connect(function(p43) -- line: 623
        -- upvalues: Linear (copy), TweenService (copy), Workspace (copy), default2 (copy), v4 (copy)
        local Union = p43.indicatorModel:FindFirstChild("Union")
        local Base = p43.indicatorModel:FindFirstChild("Base")

        if not (Union and Base) then
            return nil
        end

        local v63 = RaycastParams.new()

        v63.FilterType = Enum.RaycastFilterType.Include
        v63.FilterDescendantsInstances = { Workspace.Terrain }

        local v64 = Workspace:Raycast(Base.Position + Vector3.new(0, 5, 0), Vector3.new(0, -30, 0), v63)
        local v65 = if v64 then v64.Position.Y else Base.Position.Y - Base.Size.Y / 2

        Base.Size = Vector3.new(Base.Size.X, 0.4, Base.Size.Z)
        Base.CFrame = Base.CFrame + Vector3.new(0, v65 + 0.2 + 0.05 - Base.Position.Y, 0)
        Base.Color = v4
        Base.Material = Enum.Material.ForceField
        Base.Transparency = 0.2
        Union.Color = v4
        Union.Material = Enum.Material.Neon
        Union.Transparency = 0.6
        default2(2.5, Linear, function(p44) -- line: 651
            -- upvalues: Union (copy), Base (copy)
            Union.Size = Vector3.new(Base.Size.X * p44, 0.4, Base.Size.Z * p44)
            Union.PivotOffset = CFrame.new((Vector3.new(0, 0, Union.Size.Z / 2)))
            Union:PivotTo(Base:GetPivot())
        end, 0, 1)
        task.delay(2.5, function() -- line: 657
            -- upvalues: Union (copy), Base (copy), TweenService (copy)
            local v70 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)

            TweenService:Create(Base, v70, {
                Transparency = 1
            }):Play()
            TweenService:Create(Union, v70, {
                Transparency = 1
            }):Play()
        end)
    end))
end

function self.onSceneShutdown(p45) -- line: 668
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    p45.sceneMaid:DoCleaning()

    local stunnedMaid = p45.stunnedMaid

    if stunnedMaid ~= nil then
        stunnedMaid:DoCleaning()
    end

    local ceilingHangMaid = p45.ceilingHangMaid

    if ceilingHangMaid ~= nil then
        ceilingHangMaid:DoCleaning()
    end

    local webStormMaid = p45.webStormMaid

    if webStormMaid ~= nil then
        webStormMaid:DoCleaning()
    end

    local stunnedPlayersMaid = p45.stunnedPlayersMaid

    if stunnedPlayersMaid ~= nil then
        local function v71(p46) -- line: 684
            return p46:DoCleaning()
        end

        for _, v72 in stunnedPlayersMaid do
            v72:DoCleaning()
        end
    end

    local stunnedPlayersMaid2 = p45.stunnedPlayersMaid

    if stunnedPlayersMaid2 ~= nil then
        table.clear(stunnedPlayersMaid2)
    end

    local localPlayerStunnedSignal = p45.localPlayerStunnedSignal

    if localPlayerStunnedSignal ~= nil then
        localPlayerStunnedSignal:Destroy()
    end

    p45.localPlayerStunnedSignal = nil
    p45:disableMusic()
    p45.caveAmbience = nil
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.BOSS_BAR)
end

function self.disableMusic(p47) -- line: 704
    local musicTracks = p47.musicTracks

    local function v73(p48) -- line: 706
        p48:Stop()
        p48:Destroy()
    end

    for v74, v75 in musicTracks do
        local _ = v74 - 1

        v75:Stop()
        v75:Destroy()
    end

    table.clear(p47.musicTracks)
end

function self.setupEnvironment(_) -- line: 715
    -- upvalues: KnitClient (copy), HW_STAGE_3_ENVIRONMENT (copy)
    KnitClient.Controllers.EnvironmentController:setupEnvironment(HW_STAGE_3_ENVIRONMENT)
end

function self.setupAudioAmbience(p50) -- line: 718
    -- upvalues: AudioManager (copy), KnitClient2 (copy), SoundService (copy), GameSound (copy)
    local AmbientReverb = SoundService.AmbientReverb

    p50.sceneMaid:GiveTask(function() -- line: 720
        -- upvalues: AmbientReverb (copy), SoundService (copy)
        SoundService.AmbientReverb = AmbientReverb
    end)
    SoundService.AmbientReverb = Enum.ReverbType.Cave

    local v76 = AudioManager:playAudioPlayer(GameSound.CAVE_AMBIENCE, {
        volumeMultiplier = 1.2,
        looped = true
    })

    p50.caveAmbience = v76
    table.insert(p50.musicTracks, v76)
    p50.sceneMaid:GiveTask(KnitClient2.Controllers.FootstepsController.footstepModifier:addModifier({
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
end

function self.listenForBossActions(p51) -- line: 739
    -- upvalues: default3 (copy)
    p51.sceneMaid:GiveTask(default3.Client:WaitFor("Halloween2024EventBossAction"):expect():Connect(function(p52) -- line: 740
        -- upvalues: p51 (copy)
        p51:routeBossAction(p52.action, p52.actionData)
    end))
end

function self.handleWebDeploy(p53, p54) -- line: 744
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), Maid (copy), make (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy), GameSound (copy), playWebCone (copy)
    local v77 = Maid.new()
    local v78 = p53:getBossModel()

    if not v78 then
        return nil
    end

    local PrimaryPart = v78.PrimaryPart
    local Humanoid = v78:FindFirstChildWhichIsA("Humanoid")
    local v79 = if Humanoid == nil then Humanoid else Humanoid:FindFirstChildWhichIsA("Animator")

    if not (Humanoid and v79) then
        return nil
    end

    local v80 = GameAnimationUtil:playAnimation(v79, AnimationType.SPIDER_QUEEN_WEB_SPRAY, {
        fadeInTime = 0.1,
        looped = false,
        speed = 1.5
    })

    task.delay(1, function() -- line: 766
        -- upvalues: v80 (copy)
        local v81 = v80

        if v80 ~= nil then
            v81 = v80:Stop(0.3)
        end

        return v81
    end)
    AudioManager:playAudio(GameSound.SPIDER_WEB_BRIDGE_FIRE, {
        rollOffMaxDistance = 400,
        volumeMultiplier = 2,
        position = PrimaryPart:GetPivot().Position
    })

    local v82 = RaycastParams.new()

    v82.FilterType = Enum.RaycastFilterType.Include
    v82:AddToFilter(Workspace.Terrain)

    local v83 = GameQueryUtil:raycast(PrimaryPart.Position + Vector3.new(0, 10, 0), Vector3.new(0, -100, 0), v82)

    if not v83 then
        return nil
    end

    local v84 = make("Attachment", {
        Position = Vector3.new(0, 3, -4),
        Parent = PrimaryPart
    })

    v77:GiveTask(v84)

    local v85 = 360 / p54.webSegments
    local v86 = (v85 + p54.additionalViewAngle) / 2
    local n1 = 0
    local v87 = false

    while true do
        if v87 then
            n1 += 2
        else
            v87 = true
        end

        if n1 < p54.webSegments then
            local v89 = CFrame.Angles(0, math.rad(n1 * v85 + p54.angleOffset), 0):VectorToWorldSpace(PrimaryPart.CFrame.LookVector)

            playWebCone(v83.Position, v84, v89, v86, p54.pullDistance, Halloween2024BossConfigs.WEB_PULL_DELAY)
            continue
        end

        break
    end

    task.delay(Halloween2024BossConfigs.WEB_PULL_DELAY, function() -- line: 814
        -- upvalues: PrimaryPart (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.SPIDER_WEB_BLOCK_CREATED, {
            rollOffMaxDistance = 250,
            position = PrimaryPart.Position
        })
    end)
    task.delay(Halloween2024BossConfigs.WEB_PULL_DELAY + 1, function() -- line: 820
        -- upvalues: v77 (copy)
        v77:DoCleaning()
    end)
end

function self.handleWebPull(p55, p56) -- line: 824
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), BedwarsImageId (copy), Halloween2024BossConfigs (copy), GameSound (copy)
    local v90 = Maid.new()
    local v91 = p55:getBossModel()
    local v92 = if v91 == nil then v91 else v91.PrimaryPart

    if not (v91 and v92) or #p56.targets == 0 then
        return nil
    end

    local v93

    if p56.anchor then
        local t9 = {
            Name = "WebAnchor",
            Size = Vector3.new(1, 1, 1)
        }

        t9.Position = p56.anchor + Vector3.new(0, 3, 0)
        t9.Transparency = 1
        t9.Anchored = true
        t9.CanCollide = false
        t9.CanQuery = false
        t9.CanTouch = false
        t9.Parent = Workspace
        v93 = make("Part", t9)
        v90:GiveTask(v93)
    else
        v93 = v92
    end

    local v94

    if p56.anchor then
        v94 = function() -- line: 860
        end
    else
        v94 = p55:playWebReel(v91)
    end

    v90:GiveTask(v94)

    local v95 = #p56.targets

    local function v96() -- line: 863
        -- upvalues: v94 (ref), v95 (ref)
        v95 -= 1

        if v95 <= 0 then
            v94()
        end
    end

    for _, v97 in p56.targets do
        local Character = v97.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if Character then
            local v98 = Maid.new()

            v90:GiveTask(v98)

            local v99 = make("Attachment", {
                Parent = Character
            })

            v98:GiveTask(v99)

            local v100 = make("Attachment", {
                Parent = v93
            })

            v98:GiveTask(v100)
            v98:GiveTask((make("Beam", {
                FaceCamera = true,
                TextureSpeed = 0.5,
                Parent = Character,
                Attachment0 = v99,
                Attachment1 = v100,
                Texture = BedwarsImageId.WEB_FLAT,
                TextureMode = Enum.TextureMode.Stretch,
                Transparency = NumberSequence.new(0)
            })))

            if v97 == Players.LocalPlayer then
                local localPlayerStunnedSignal = p55.localPlayerStunnedSignal

                if localPlayerStunnedSignal ~= nil then
                    localPlayerStunnedSignal:Fire(true)
                end

                v98:GiveTask(function() -- line: 905
                    -- upvalues: p55 (copy)
                    local localPlayerStunnedSignal = p55.localPlayerStunnedSignal

                    if localPlayerStunnedSignal ~= nil then
                        localPlayerStunnedSignal:Fire(false)
                    end
                end)
            end

            AudioManager:playAudio(GameSound.BOW_DRAW, {
                rollOffMinDistance = 150,
                rollOffMaxDistance = 300,
                position = Character.Position
            })

            if v97 ~= Players.LocalPlayer then
                local v101 = make("BillboardGui", {
                    StudsOffset = Vector3.new(0, 4, 0),
                    AlwaysOnTop = true,
                    Size = UDim2.fromOffset(110, 110),
                    Parent = Character
                })

                v98:GiveTask(v101)
                make("ImageLabel", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    Image = BedwarsImageId.BOW_ARROW_ICON_SOLID,
                    Parent = v101
                })
                TweenService:Create(make("UIScale", {
                    Scale = 0.8,
                    Parent = v101
                }), TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    Scale = 1.15
                }):Play()
            end

            local stunnedPlayersMaid = p55.stunnedPlayersMaid

            if stunnedPlayersMaid ~= nil then
                stunnedPlayersMaid[v97.UserId] = v98
            end

            v98:GiveTask(v96)
            v98:GiveTask(function() -- line: 948
                -- upvalues: p55 (copy), v97 (copy), v98 (copy)
                local stunnedPlayersMaid = p55.stunnedPlayersMaid

                if stunnedPlayersMaid ~= nil then
                    stunnedPlayersMaid = stunnedPlayersMaid[v97.UserId]
                end

                if stunnedPlayersMaid == v98 then
                    p55.stunnedPlayersMaid[v97.UserId] = nil
                end
            end)
        end
    end

    v90:GiveTask(task.delay(Halloween2024BossConfigs.WEB_PULL_DURATION, function() -- line: 961
        -- upvalues: v90 (copy)
        v90:DoCleaning()
    end))
end

function self.playWebReel(_, p58) -- line: 965
    -- upvalues: RunService (copy)
    local t10 = {}

    for _, descendant in p58:GetDescendants() do
        if descendant:IsA("Motor6D") then
            t10[descendant.Name] = descendant
        end
    end

    local elapsed = os.clock()
    local connection = RunService.PreSimulation:Connect(function() -- line: 985
        -- upvalues: t10 (copy), elapsed (copy)
        local v103 = (os.clock() - elapsed) * 3.141592653589793 * 2 * 1
        local v104 = math.sin(v103)
        local v106 = math.sin(v103 + 3.141592653589793)
        local v107 = v104 * 15

        if v107 == nil then
            v107 = 0
        end

        local Waist = t10.Waist

        if Waist then
            Waist.Transform = CFrame.Angles(0.2617993877991494, math.rad(v107), 0)
        end

        local v108 = v104 * 60 + 55
        local n2 = 0
        local RightShoulder = t10.RightShoulder

        if RightShoulder then
            RightShoulder.Transform = CFrame.Angles(math.rad(v108), math.rad(n2), 0)
        end

        local v109 = 50 - v104 * 45
        local n3 = 0
        local RightElbow = t10.RightElbow

        if RightElbow then
            RightElbow.Transform = CFrame.Angles(math.rad(v109), math.rad(n3), 0)
        end

        local v110 = v106 * 60 + 55
        local n4 = 0
        local LeftShoulder = t10.LeftShoulder

        if LeftShoulder then
            LeftShoulder.Transform = CFrame.Angles(math.rad(v110), math.rad(n4), 0)
        end

        local v111 = 50 - v106 * 45
        local n5 = 0
        local LeftElbow = t10.LeftElbow

        if LeftElbow then
            LeftElbow.Transform = CFrame.Angles(math.rad(v111), math.rad(n5), 0)
        end
    end)
    local v112 = false

    return function() -- line: 997
        -- upvalues: t10 (copy), connection (copy), v112 (ref)
        if v112 then
            return nil
        end

        v112 = true
        connection:Disconnect()

        local function v113(p59) -- line: 1003
            p59.Transform = CFrame.new()

            return p59.Transform
        end

        for _, v114 in t10 do
            v114.Transform = CFrame.new()

            local _ = v114.Transform
        end
    end
end

function self.watchWebEscape(_, p61) -- line: 1012
    -- upvalues: AudioManager (copy), Maid (copy), src2 (copy), UserInputService (copy), default3 (copy), Halloween2024BossConfigs (copy), GameSound (copy), WebEscapeMeter (copy)
    local v115 = Maid.new()
    local v116, v117 = src2.createBinding(0)
    local v118, v119 = src2.createBinding(1)
    local v120 = src2.mount(src2.createElement(WebEscapeMeter, {
        Progress = v116,
        Pop = v118
    }), p61)

    v115:GiveTask(function() -- line: 1020
        -- upvalues: v120 (copy), src2 (copy)
        return src2.unmount(v120)
    end)

    local WEB_ESCAPE_PRESSES = Halloween2024BossConfigs.WEB_ESCAPE_PRESSES
    local n6 = 0

    v115:GiveTask(UserInputService.InputBegan:Connect(function(p62) -- line: 1026
        -- upvalues: v117 (copy), v119 (copy), WEB_ESCAPE_PRESSES (copy), n6 (ref), AudioManager (copy), default3 (copy), GameSound (copy)
        if (p62.KeyCode == Enum.KeyCode.Space or p62.KeyCode == Enum.KeyCode.ButtonA or p62.UserInputType == Enum.UserInputType.Touch) and not (n6 >= WEB_ESCAPE_PRESSES) then
            n6 += 1
            v117(n6 / WEB_ESCAPE_PRESSES)
            v119(1.08)
            task.delay(0.06, function() -- line: 1034
                -- upvalues: v119 (copy)
                return v119(1)
            end)
            AudioManager:playAudio(GameSound.SPIDER_WEB_BLOCK_CREATED, {
                volumeMultiplier = 0.4
            })

            if n6 == WEB_ESCAPE_PRESSES then
                default3.Client:GetNamespace("Halloween2024Remotes"):Get("BreakFreeFromWeb"):SendToServer()
            end

            return
        end

        return nil
    end))

    return v115
end

function self.handleWebRelease(p63, p64) -- line: 1046
    local UserId = p64.player.UserId
    local stunnedPlayersMaid = p63.stunnedPlayersMaid

    if stunnedPlayersMaid ~= nil then
        local v121 = stunnedPlayersMaid[UserId]

        if v121 ~= nil then
            v121:DoCleaning()
        end
    end

    local stunnedPlayersMaid2 = p63.stunnedPlayersMaid

    if stunnedPlayersMaid2 ~= nil then
        stunnedPlayersMaid2[UserId] = nil
    end
end

function self.handleWebShoot(p65, p66) -- line: 1060
    -- upvalues: AudioManager (copy), OutQuint (copy), Players (copy), default2 (copy), GameSound (copy)
    local v122 = p65:getBossModel()

    if not v122 then
        return nil
    end

    local Pivot = v122:GetPivot()

    AudioManager:playAudio(GameSound.SPIDER_WEB_BRIDGE_IMPACT, {
        rollOffMaxDistance = 400,
        volumeMultiplier = 2,
        position = v122:GetPivot().Position
    })

    local PlayerByUserId = Players:GetPlayerByUserId(p66.targetUserId)

    if PlayerByUserId ~= nil then
        PlayerByUserId = PlayerByUserId.Character

        if PlayerByUserId ~= nil then
            PlayerByUserId = PlayerByUserId:GetPivot()
        end
    end

    if PlayerByUserId then
        default2(0.5, OutQuint, function(p67) -- line: 1083
            -- upvalues: v122 (copy)
            v122:PivotTo(p67)
        end, v122:GetPivot(), CFrame.new(v122:GetPivot().Position, PlayerByUserId.Position))
    end

    task.delay(1, function() -- line: 1088
        -- upvalues: v122 (copy), Pivot (copy), OutQuint (copy), default2 (copy)
        default2(0.5, OutQuint, function(p68) -- line: 1089
            -- upvalues: v122 (copy)
            v122:PivotTo(p68)
        end, v122:GetPivot(), Pivot)
    end)
end

function self.handleLegSpike(p69, p70) -- line: 1094
    -- upvalues: AudioManager (copy), KnitClient (copy), Promise (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    if not p69:getBossModel() then
        return nil
    end

    local function v123(p71) -- line: 1099
        -- upvalues: p70 (copy), AudioManager (copy), KnitClient (copy), Promise (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local v124 = p71
        local clone = ReplicatedStorage.Assets.Misc.SpiderQueenSpike:Clone()

        clone.Size *= 0.75

        local v125 = Vector3.FromNormalId(Enum.NormalId.Top) * (clone.Size.Y / 2 - 1)
        local v126 = Vector3.FromNormalId(Enum.NormalId.Bottom) * (clone.Size.Y / 2)
        local v127 = CFrame.new(p71.Position) * CFrame.Angles(0, 0, 3.141592653589793)

        v124 = v127
        clone.Anchored = true
        clone:PivotTo(v127 + v126)
        clone.Parent = Workspace

        local clone2 = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

        clone2:PivotTo(v127)
        clone2.Parent = Workspace

        local v128 = EffectUtil:enableInstanceEffect(clone2)

        AudioManager:playAudio(GameSound.FALLING_ROCKS, {
            volumeMultiplier = 2,
            rollOffMaxDistance = 150,
            position = v127.Position
        })
        task.wait(p70.spikeDelaySec)
        v128:DoCleaning()
        task.delay(2, function() -- line: 1126
            -- upvalues: clone2 (copy)
            return clone2:Destroy()
        end)
        Promise.defer(function() -- line: 1129
            -- upvalues: v124 (ref), clone (copy), v125 (copy), v126 (copy), AudioManager (copy), KnitClient (copy), TweenService (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.SPIKE_ERUPT, {
                volumeMultiplier = 2,
                rollOffMaxDistance = 150,
                position = v124.Position
            })
            KnitClient.Controllers.ScreenShakeController:shake(v124.Position, v124.Position, {
                magnitude = 2.5
            })

            local v129 = TweenService:Create(clone, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {
                CFrame = v124 + v125
            })

            v129:Play()
            v129.Completed:Wait()
            task.wait(0.7)

            local v130 = TweenService:Create(clone, TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {
                CFrame = v124 + v126
            })

            v130:Play()
            v130.Completed:Wait()
            clone:Destroy()
        end)
    end

    for v131, v132 in p70.spawns do
        local _ = v131 - 1

        v123(v132)
    end
end

function self.handleRelocation(p72, p73) -- line: 1160
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Maid (copy), make (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy)
    local v133 = p72:getBossModel()

    if not v133 then
        return nil
    end

    local Humanoid = v133:FindFirstChildWhichIsA("Humanoid")
    local v134 = if Humanoid == nil then Humanoid else Humanoid:FindFirstChildWhichIsA("Animator")

    if not (Humanoid and v134) or not v133.PrimaryPart then
        return nil
    end

    GameAnimationUtil:playAnimation(v134, AnimationType.SPIDER_QUEEN_WEB_CAST_SKY, {
        looped = false
    })

    local v135 = Maid.new()
    local t11 = {}
    local Descendants = v133:GetDescendants()

    local function v136(p74) -- line: 1184
        -- upvalues: t11 (copy), TweenService (copy), Halloween2024BossConfigs (copy)
        if not p74:IsA("BasePart") then
            return
        end

        t11[p74] = p74.Transparency
        TweenService:Create(p74, TweenInfo.new(Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION), {
            Transparency = 1
        }):Play()
    end

    for v137, v138 in Descendants do
        v136(v138, v137 - 1, Descendants)
    end

    p72:castWebUp(v133)

    local RELOCATE_STOMP_DAMAGE_RADIUS = Halloween2024BossConfigs.RELOCATE_STOMP_DAMAGE_RADIUS
    local position = p73.position
    local v141 = make("Part", {
        CFrame = CFrame.new(position + Vector3.new(0, 0.375, 0)) * CFrame.Angles(0, 0, 1.5707963267948966),
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        Shape = Enum.PartType.Cylinder,
        Size = Vector3.new(0.75, RELOCATE_STOMP_DAMAGE_RADIUS * 2, RELOCATE_STOMP_DAMAGE_RADIUS * 2),
        Material = Enum.Material.ForceField,
        Transparency = 0.2,
        Color = Color3.fromRGB(255, 41, 0),
        Parent = Workspace
    })

    v135:GiveTask(v141)

    local clone = v141:Clone()

    clone.Material = Enum.Material.Neon
    clone.Size = Vector3.new(0.6, 0, 0)
    clone.Transparency = 0.6
    clone.Parent = Workspace
    v135:GiveTask(clone)
    TweenService:Create(clone, TweenInfo.new(Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION + Halloween2024BossConfigs.RELOCATE_STOMP_DELAY), {
        Size = v141.Size
    }):Play()
    task.delay(Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION + Halloween2024BossConfigs.RELOCATE_STOMP_DELAY - 1, function() -- line: 1230
        -- upvalues: v133 (copy), v134 (copy), v135 (copy), t11 (copy), v141 (copy), clone (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy)
        local function v142(p75, p76) -- line: 1231
            -- upvalues: TweenService (copy), Halloween2024BossConfigs (copy)
            TweenService:Create(p76, TweenInfo.new(Halloween2024BossConfigs.RELOCATE_STOMP_DELAY, Enum.EasingStyle.Exponential), {
                Transparency = p75
            }):Play()
        end

        for v143, v144 in t11 do
            v142(v144, v143, t11)
        end

        GameAnimationUtil:playAnimation(v134, AnimationType.SPIDER_QUEEN_LANDING, {
            looped = false
        })
        task.delay(Halloween2024BossConfigs.RELOCATE_STOMP_DELAY, function() -- line: 1243
            -- upvalues: v141 (copy), clone (copy), TweenService (copy)
            TweenService:Create(clone, TweenInfo.new(1, Enum.EasingStyle.Exponential), {
                Transparency = 1
            }):Play()
            TweenService:Create(v141, TweenInfo.new(1, Enum.EasingStyle.Exponential), {
                Transparency = 1
            }):Play()
        end)
        task.delay(1, function() -- line: 1251
            -- upvalues: v133 (copy), v135 (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            local Position = v133:GetPivot().Position

            AudioManager:playAudio(GameSound.SPIKE_ERUPT, {
                rollOffMinDistance = 150,
                rollOffMaxDistance = 300,
                position = Position
            })
            KnitClient2.Controllers.ScreenShakeController:shake(Position, Vector3.new(0, -1, 0), {
                zMagnitude = 2,
                magnitude = 2,
                cycles = 3,
                duration = 0.18
            })

            local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()
            local v146 = Vector3.new(0, select(2, v133:GetBoundingBox()).Y / 2, 0)

            clone:PivotTo(CFrame.new(Position - v146))
            clone.Parent = Workspace
            EffectUtil:playEffects(clone:GetChildren(), nil, {
                destroyAfterSec = 1,
                sizeMultiplier = 3
            })
            task.delay(1, function() -- line: 1273
                -- upvalues: clone (copy)
                return clone:Destroy()
            end)
            v135:DoCleaning()
        end)
    end)
end

function self.handleSlice(p77, p78) -- line: 1280
    -- upvalues: default (copy), AudioManager (copy), OutCubic (copy), OutQuint (copy), make (copy), Players (copy), ReplicatedStorage (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), default3 (copy), Halloween2024BossConfigs (copy), GameSound (copy), WeldUtil (copy)
    local v147 = p77:getBossModel()

    if not v147 then
        return nil
    end

    local Pivot = v147:GetPivot()
    local PlayerByUserId = Players:GetPlayerByUserId(p78.targetUserId)

    if PlayerByUserId ~= nil then
        PlayerByUserId = PlayerByUserId.Character

        if PlayerByUserId ~= nil then
            PlayerByUserId = PlayerByUserId:GetPivot()
        end
    end

    if PlayerByUserId then
        default2(0.5, OutQuint, function(p79) -- line: 1297
            -- upvalues: v147 (copy)
            v147:PivotTo(p79)
        end, v147:GetPivot(), CFrame.new(v147:GetPivot().Position, PlayerByUserId.Position))
    end

    local Position = v147:GetPivot().Position

    AudioManager:playAudio(GameSound.SPIDER_ATTACK_1, {
        rollOffMaxDistance = 300,
        volumeMultiplier = 1.5,
        position = Position
    })
    task.delay(Halloween2024BossConfigs.SLICE_WINDUP, function() -- line: 1308
        -- upvalues: v147 (copy), Pivot (copy), default (copy), AudioManager (copy), OutCubic (copy), OutQuint (copy), make (copy), Players (copy), ReplicatedStorage (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), default3 (copy), GameSound (copy), WeldUtil (copy)
        local clone = ReplicatedStorage.Assets.Misc.SpiderQueenSlice:Clone()

        clone.Handle.Size = clone.Handle.Size * 5.5

        local Humanoid = v147:FindFirstChild("Humanoid")

        if Humanoid then
            Humanoid:AddAccessory(clone)
        end

        WeldUtil:weldCharacterAccessories(v147)

        local Size = clone.Handle.Size
        local v148 = if Size.X >= Size.Y and Size.X >= Size.Z then Vector3.new(Size.X / 2, 0, 0) elseif Size.Y >= Size.Z then Vector3.new(0, Size.Y / 2, 0) else Vector3.new(0, 0, Size.Z / 2)

        make("Trail", {
            Lifetime = 0.15,
            LightEmission = 0,
            FaceCamera = true,
            Attachment0 = make("Attachment", {
                Position = v148,
                Parent = clone.Handle
            }),
            Attachment1 = make("Attachment", {
                Position = v148 * -1,
                Parent = clone.Handle
            }),
            Color = ColorSequence.new(Color3.fromRGB(255, 255, 255)),
            Transparency = NumberSequence.new(0.7, 1),
            Parent = clone.Handle
        })
        default2(0.6, OutCubic, function(p80) -- line: 1336
            -- upvalues: clone (copy)
            for v152, descendant in (clone:GetDescendants()) do
                local _ = v152 - 1

                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant.Transparency = p80
                end
            end
        end, 1, 0)

        local v153 = v147:WaitForChild("Humanoid", 5)

        if not v153 then
            default.Warn("Halloween2024Stage3SceneController: \"Humanoid\" did not appear under " .. v147:GetFullName())

            return nil
        end

        local v154 = v153:WaitForChild("Animator", 5)

        if v154 then
            local v155 = GameAnimationUtil:playAnimation(v154, AnimationType.SPIDER_BOSS_SPIN, {
                speed = 0.7
            })
            local SCYTHE_SPIN_1 = GameSound.SCYTHE_SPIN_1
            local BasePart = v147:FindFirstChildWhichIsA("BasePart")

            if BasePart ~= nil then
                BasePart = BasePart.Position
            end

            local t13 = {
                position = BasePart,
                volumeMultiplier = 3,
                rollOffMaxDistance = 400,
                rollOffMinDistance = 60
            }

            t13.looped = false
            AudioManager:playAudio(SCYTHE_SPIN_1, t13)

            local v156 = false
            local connection = clone.Handle.Touched:Connect(function(p81) -- line: 1377
                -- upvalues: v156 (ref), Players (copy), default3 (copy)
                if not (Players.LocalPlayer.Character and p81:IsDescendantOf(Players.LocalPlayer.Character)) then
                    return
                end

                if v156 then
                    return nil
                end

                v156 = true
                default3.Client:Get("HitSpiderSword"):SendToServer()
            end)
            local v157

            if v155 ~= nil then
                v155 = v155.Stopped:Once(function() -- line: 1390
                    -- upvalues: clone (copy), connection (copy), v157 (ref), v147 (copy), Pivot (copy), OutCubic (copy), OutQuint (copy), default2 (copy)
                    connection:Disconnect()

                    local v158 = v157

                    if v158 ~= nil then
                        v158:Disconnect()
                    end

                    default2(0.6, OutCubic, function(p82) -- line: 1397
                        -- upvalues: clone (copy)
                        for v159, descendant in (clone:GetDescendants()) do
                            local _ = v159 - 1

                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                descendant.Transparency = p82
                            end
                        end
                    end, 0, 1)
                    default2(0.5, OutQuint, function(p83) -- line: 1411
                        -- upvalues: v147 (copy)
                        v147:PivotTo(p83)
                    end, v147:GetPivot(), Pivot)
                    task.delay(0.8, function() -- line: 1414
                        -- upvalues: clone (copy)
                        clone:Destroy()
                    end)
                end)
            end

            v157 = v155

            return
        end

        default.Warn("Halloween2024Stage3SceneController: \"Animator\" did not appear under " .. v153:GetFullName())

        return nil
    end)
end

function self.fadeOutBoss(p84) -- line: 1422
    -- upvalues: TweenService (copy), Halloween2024BossConfigs (copy)
    local v160 = p84:getBossModel()

    if not v160 then
        return nil
    end

    local t14 = {}
    local Descendants = v160:GetDescendants()

    local function v161(p85) -- line: 1429
        -- upvalues: t14 (copy), TweenService (copy), Halloween2024BossConfigs (copy)
        if not p85:IsA("BasePart") then
            return
        end

        t14[p85] = p85.Transparency
        TweenService:Create(p85, TweenInfo.new(Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION), {
            Transparency = 1
        }):Play()
    end

    for v162, v163 in Descendants do
        v161(v163, v162 - 1, Descendants)
    end

    return function() -- line: 1443
        -- upvalues: t14 (copy), TweenService (copy), Halloween2024BossConfigs (copy)
        local function v164(p86, p87) -- line: 1444
            -- upvalues: TweenService (copy), Halloween2024BossConfigs (copy)
            TweenService:Create(p87, TweenInfo.new(Halloween2024BossConfigs.RELOCATE_STOMP_DELAY, Enum.EasingStyle.Exponential), {
                Transparency = p86
            }):Play()
        end

        for v165, v166 in t14 do
            v164(v166, v165, t14)
        end
    end
end

function self.handleVoidGame(p88, p89) -- line: 1455
    -- upvalues: Flamework (copy), default (copy), AnnouncementVariant (copy), AudioManager (copy), KnitClient2 (copy), PingType (copy), make (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsImageId (copy), Halloween2024BossConfigs (copy), GameSound (copy), b44cff (copy), fillCaveWithDust (copy)
    local v167 = p88:getBossModel()

    if v167 then
        local v168 = v167:WaitForChild("Humanoid", 5)

        if v168 then
            local v169 = v168:WaitForChild("Animator", 5)

            if v169 then
                local v170 = p88:fadeOutBoss()

                GameAnimationUtil:playAnimation(v169, AnimationType.SPIDER_QUEEN_WEB_CAST_SKY, {
                    looped = false
                })
                p88:castWebUp(v167)

                local landingCFrame = p89.landingCFrame

                fillCaveWithDust(landingCFrame.Position, p89.gameEndTime - Workspace:GetServerTimeNow())
                task.spawn(function() -- line: 1480
                    -- upvalues: p89 (copy), KnitClient2 (copy), Workspace (copy)
                    while Workspace:GetServerTimeNow() < p89.gameEndTime do
                        local CurrentCamera = Workspace.CurrentCamera

                        if CurrentCamera ~= nil then
                            CurrentCamera = CurrentCamera.CFrame.Position
                        end

                        if CurrentCamera == nil then
                            CurrentCamera = Vector3.new(0, 0, 0)
                        end

                        KnitClient2.Controllers.ScreenShakeController:shake(CurrentCamera, Vector3.new(0, -1, 0), {
                            magnitude = 0.3,
                            cycles = 4,
                            duration = 0.5
                        })
                        task.wait(0.5)
                    end
                end)

                local connection = Workspace.ChildAdded:Connect(function(p90) -- line: 1501
                    -- upvalues: p89 (copy), make (copy), b44cff (copy)
                    if p90.Name ~= "ArachneStalactite" or #p89.gapRocks > 0 then
                        return nil
                    end

                    make("Highlight", {
                        FillTransparency = 0.75,
                        OutlineTransparency = 0.2,
                        FillColor = b44cff,
                        OutlineColor = Color3.fromRGB(255, 255, 255),
                        DepthMode = Enum.HighlightDepthMode.Occluded,
                        Parent = p90
                    })
                end)

                task.delay(p89.gameEndTime - Workspace:GetServerTimeNow(), function() -- line: 1514
                    -- upvalues: connection (copy)
                    return connection:Disconnect()
                end)

                for _, v171 in p89.gapRocks do
                    local v172 = make("Highlight", {
                        FillTransparency = 0.75,
                        OutlineTransparency = 0.2,
                        FillColor = b44cff,
                        OutlineColor = Color3.fromRGB(255, 255, 255),
                        DepthMode = Enum.HighlightDepthMode.Occluded,
                        Parent = v171
                    })

                    task.delay(p89.gameEndTime - Workspace:GetServerTimeNow(), function() -- line: 1528
                        -- upvalues: v172 (copy)
                        return v172:Destroy()
                    end)

                    local v173 = Flamework.resolveDependency("client/controllers/game/ping/ping-controller@PingController"):createIndicator(v171.Position, PingType.ATTACK, nil, {
                        hidePlayerIcon = true,
                        indicatorLifetime = p89.gameEndTime - Workspace:GetServerTimeNow(),
                        image = BedwarsImageId.BOW_ARROW_ICON_SOLID
                    })

                    v172.Destroying:Connect(function() -- line: 1537
                        -- upvalues: v173 (copy)
                        return v173:destroy()
                    end)
                end

                local v174 = Halloween2024BossConfigs.FOG_RAISE_DURATION + Halloween2024BossConfigs.FOG_RAISED_HOLD_DURATION + Halloween2024BossConfigs.FOG_LOWER_DURATION

                task.delay(p89.gameEndTime - v174 - Workspace:GetServerTimeNow(), function() -- line: 1543
                    -- upvalues: p89 (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
                    local v175 = AudioManager:playAudio(GameSound.GHOST_PILLAR_LOOP, {
                        volumeMultiplier = 2,
                        looped = true
                    })

                    task.delay(p89.gameEndTime - Workspace:GetServerTimeNow(), function() -- line: 1548
                        -- upvalues: v175 (copy)
                        local v176 = v175

                        if v175 ~= nil then
                            v176 = v175:Destroy()
                        end

                        return v176
                    end)
                end)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/announcement/announcement-controller@AnnouncementController"):sendAnnouncement(AnnouncementVariant.countdown({
                    message = "CLIMB UP!",
                    important = true,
                    endTime = p89.gameEndTime,
                    duration = p89.gameEndTime - Workspace:GetServerTimeNow(),
                    themeColor = b44cff
                }))
                task.delay(p89.gameEndTime - Workspace:GetServerTimeNow(), function() -- line: 1565
                    -- upvalues: p88 (copy), v167 (copy), v169 (copy), v170 (copy), landingCFrame (copy)
                    return p88:dropFromCeiling(v167, v169, landingCFrame, v170)
                end)

                return
            end

            default.Warn("Halloween2024Stage3SceneController: \"Animator\" did not appear under " .. v168:GetFullName())
        else
            default.Warn("Halloween2024Stage3SceneController: \"Humanoid\" did not appear under " .. v167:GetFullName())
        end
    end

    return nil
end

function self.attachHangThread(_, p92, p93) -- line: 1569
    -- upvalues: make (copy), Workspace (copy)
    local t15 = {
        Name = "ArachneThreadAnchor",
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Transparency = 1,
        Size = Vector3.new(1, 1, 1),
        Position = p93 + Vector3.new(0, 150, 0)
    }

    t15.Parent = Workspace

    local v177 = make("Part", t15)
    local v178 = make("Attachment", {
        Parent = p92
    })

    v177.Destroying:Once(function() -- line: 1588
        -- upvalues: v178 (copy)
        return v178:Destroy()
    end)
    make("Beam", {
        LightEmission = 0.4,
        Width0 = 1,
        Width1 = 1,
        FaceCamera = true,
        Attachment0 = make("Attachment", {
            Parent = v177
        }),
        Attachment1 = v178,
        Color = ColorSequence.new(Color3.fromRGB(235, 235, 235)),
        Transparency = NumberSequence.new(0.1),
        Parent = v177
    })

    return v177
end

function self.playRoar(_, p95) -- line: 1606
    -- upvalues: TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy)
    local Humanoid = p95:FindFirstChildWhichIsA("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChildWhichIsA("Animator")
    end

    local PrimaryPart = p95.PrimaryPart

    if not (Humanoid and PrimaryPart) then
        return nil
    end

    local v179 = GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_IDLE_AGGRO, {
        looped = false
    })
    local CFrame = PrimaryPart.CFrame
    local v180 = CFrame + Vector3.new(0, Halloween2024BossConfigs.ROAR_LIFT, 0)
    local v181 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

    TweenService:Create(PrimaryPart, v181, {
        CFrame = v180
    }):Play()
    task.delay(Halloween2024BossConfigs.PHASE_TRANSITION_DURATION, function() -- line: 1629
        -- upvalues: PrimaryPart (copy), v179 (copy), CFrame (copy), v180 (copy), v181 (copy), TweenService (copy)
        if v179 ~= nil then
            v179:Stop(0.2)
        end

        if not PrimaryPart.Parent or (PrimaryPart.Position - v180.Position).Magnitude > 0.5 then
            return nil
        end

        TweenService:Create(PrimaryPart, v181, {
            CFrame = CFrame
        }):Play()
    end)
end

function self.handleBroodFrenzy(p96) -- line: 1648
    -- upvalues: make (copy), TweenService (copy), ff3b3b (copy)
    local v182 = p96:getBossModel()

    if not v182 then
        return nil
    end

    p96:playRoar(v182)

    local v183 = make("Highlight", {
        FillTransparency = 0.8,
        OutlineTransparency = 0.3,
        FillColor = ff3b3b,
        OutlineColor = ff3b3b,
        DepthMode = Enum.HighlightDepthMode.Occluded,
        Parent = v182
    })

    TweenService:Create(v183, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        OutlineTransparency = 0.8
    }):Play()
    p96.sceneMaid:GiveTask(v183)
end

function self.handleVenomSpit(p97, p98) -- line: 1667
    -- upvalues: AudioManager (copy), Linear (copy), make (copy), Workspace (copy), default2 (copy), Halloween2024BossConfigs (copy), GameSound (copy), v3 (copy), makeFloorDisc (copy)
    local v184 = p97:getBossModel()

    if not v184 then
        return nil
    end

    local VenomPools = Halloween2024BossConfigs.VenomPools
    local v185 = v184:GetPivot().Position + Vector3.new(0, 6, 0)

    AudioManager:playAudio(GameSound.GOO_SPIT, {
        rollOffMinDistance = 40,
        rollOffMaxDistance = 300,
        volumeMultiplier = 2.5,
        position = v185
    })

    for _, v186 in p98.targets do
        local v187 = makeFloorDisc(v186, VenomPools.RADIUS, v3, Enum.Material.ForceField)

        task.delay(VenomPools.FLIGHT_TIME, function() -- line: 1684
            -- upvalues: v187 (copy)
            return v187:Destroy()
        end)

        local v188 = make("Part", {
            Size = Vector3.new(2.5, 2.5, 2.5),
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Shape = Enum.PartType.Ball,
            Material = Enum.Material.Neon,
            Color = v3,
            Position = v185,
            Parent = Workspace
        })

        default2(VenomPools.FLIGHT_TIME, Linear, function(p99) -- line: 1701
            -- upvalues: v185 (copy), v186 (copy), v188 (copy)
            v188.Position = v185:Lerp(v186, p99) + Vector3.new(0, math.sin(p99 * 3.141592653589793) * 25, 0)
        end)
        task.delay(VenomPools.FLIGHT_TIME, function() -- line: 1706
            -- upvalues: v188 (copy)
            return v188:Destroy()
        end)
    end
end

function self.watchVenomPools(p100) -- line: 1711
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy), v3 (copy), makeFloorDisc (copy)
    p100.sceneMaid:GiveTask(WatchCollectionTag("ArachneVenomPool", function(p101) -- line: 1712
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy), v3 (copy), makeFloorDisc (copy)
        local VenomPools = Halloween2024BossConfigs.VenomPools
        local Position = p101.Position
        local v193 = makeFloorDisc(Position - Vector3.new(0, 0.2, 0), VenomPools.RADIUS, v3, Enum.Material.Neon)

        v193.Size = Vector3.new(0.3, 0, 0)
        v193.Transparency = 0.45
        TweenService:Create(v193, TweenInfo.new(0.25, Enum.EasingStyle.Back), {
            Size = Vector3.new(0.3, VenomPools.RADIUS * 2, VenomPools.RADIUS * 2)
        }):Play()

        local clone = ReplicatedStorage.Assets.Effects.CrabPoisonParticle:Clone()

        clone.Position = Position
        clone.Anchored = true
        clone.CanCollide = false
        clone.Transparency = 1
        clone.Parent = Workspace

        local clone2 = ReplicatedStorage.Assets.Effects.TrapperVenomBurst:Clone()

        clone2.Position = Position
        clone2.Parent = Workspace
        EffectUtil:playEffects({
            clone2
        }, nil, {
            destroyAfterSec = 2,
            sizeMultiplier = 2
        })
        AudioManager:playAudio(GameSound.GOO_SPLAT, {
            rollOffMinDistance = 40,
            rollOffMaxDistance = 200,
            volumeMultiplier = 2,
            position = Position
        })
        p101.Destroying:Once(function() -- line: 1741
            -- upvalues: v193 (copy), clone (copy), TweenService (copy)
            clone:Destroy()
            TweenService:Create(v193, TweenInfo.new(0.5), {
                Transparency = 1
            }):Play()
            task.delay(0.5, function() -- line: 1746
                -- upvalues: v193 (copy)
                return v193:Destroy()
            end)
        end)
    end))
end

function self.watchEggSacs(p102) -- line: 1752
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy), b44cff (copy), ff3b3b (copy)
    p102.sceneMaid:GiveTask(WatchCollectionTag("SpiderEgg", function(p103) -- line: 1753
        -- upvalues: AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy), b44cff (copy), ff3b3b (copy)
        local Attribute = p103:GetAttribute(Halloween2024BossConfigs.EggSacs.HATCH_TIME_ATTRIBUTE)

        if Attribute == nil then
            return nil
        end

        local v197 = Maid.new()
        local Position = p103:GetPivot().Position
        local clone = ReplicatedStorage.Assets.Misc.RottenEgg:Clone()

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
            end
        end

        local ExtentsSize = clone:GetExtentsSize()

        clone:ScaleTo(clone:GetScale() * (5 / math.max(ExtentsSize.X, ExtentsSize.Y, ExtentsSize.Z)))
        clone:PivotTo(CFrame.new(Position))
        clone.Parent = Workspace
        v197:GiveTask(clone)

        local v198 = make("Highlight", {
            FillTransparency = 0.6,
            OutlineTransparency = 0,
            FillColor = b44cff,
            OutlineColor = Color3.fromRGB(255, 255, 255),
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
            Parent = clone
        })
        local v199 = make("BillboardGui", {
            StudsOffset = Vector3.new(0, 4.5, 0),
            AlwaysOnTop = true,
            Size = UDim2.fromOffset(80, 60),
            Parent = clone
        })
        local v200 = make("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 40,
            TextStrokeTransparency = 0,
            Size = UDim2.fromScale(1, 1),
            Font = Enum.Font.GothamBlack,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromHex("2a0f3d"),
            Parent = v199
        })

        v197:GiveTask(RunService.RenderStepped:Connect(function() -- line: 1803
            -- upvalues: Attribute (copy), v198 (copy), v200 (copy), Workspace (copy), ff3b3b (copy)
            local v202 = math.max(Attribute - Workspace:GetServerTimeNow(), 0)

            v200.Text = tostring((math.ceil(v202)))
            v200.TextColor3 = if v202 <= 3 then ff3b3b else Color3.fromRGB(255, 255, 255)

            local v205 = if v202 <= 3 then 14 else 5

            v198.FillTransparency = math.sin(os.clock() * v205) * 0.25 + 0.45
        end))
        p103.Destroying:Once(function() -- line: 1811
            -- upvalues: p103 (copy), v197 (copy), Position (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            local v207 = p103:GetAttribute("Hatched") == true

            v197:DoCleaning()

            if v207 then
                AudioManager:playAudio(GameSound.SPIDER_QUEEN_SPIDERLING_SUMMON_1, {
                    rollOffMaxDistance = 250,
                    position = Position
                })

                return nil
            end

            local clone = ReplicatedStorage.Assets.Effects.EggExplosion:Clone()

            clone.Position = Position
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 2
            })
            AudioManager:playAudio(GameSound.EGG_EXPLOSION, {
                rollOffMaxDistance = 250,
                position = Position
            })
        end)
    end))
end

function self.handleRoofStalactite(_, p105) -- line: 1834
    -- upvalues: AudioManager (copy), TweenService (copy), Halloween2024BossConfigs (copy), GameSound (copy), puffDust (copy), dropCeilingDebris (copy), crashStalactite (copy)
    local Stalactites = Halloween2024BossConfigs.Stalactites
    local rock, position, landedCFrame = p105.rock, p105.position, p105.landedCFrame

    if p105.state == "hit" then
        if rock then
            local v210 = Vector3.new(math.random() - 0.5, 0, math.random() - 0.5).Unit * 0.6

            TweenService:Create(rock, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 2, true), {
                CFrame = rock.CFrame + v210
            }):Play()
            AudioManager:playAudio(GameSound.ROCK_CRUMBLE_2, {
                rollOffMaxDistance = 300,
                position = position
            })
            dropCeilingDebris(position)
        end

        return nil
    end

    if p105.state == "fall" then
        if not (rock and landedCFrame) then
            return nil
        end

        local Highlight = rock:FindFirstChildWhichIsA("Highlight")

        if Highlight ~= nil then
            Highlight:Destroy()
        end

        TweenService:Create(rock, TweenInfo.new(Stalactites.FALL_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            CFrame = landedCFrame
        }):Play()
        AudioManager:playAudio(GameSound.ROCK_CRUMBLE_1, {
            rollOffMaxDistance = 300,
            position = rock.Position
        })
        task.delay(Stalactites.FALL_TIME, function() -- line: 1872
            -- upvalues: position (copy), crashStalactite (copy)
            return crashStalactite(position, 2.5)
        end)

        return nil
    end

    AudioManager:playAudio(GameSound.ROCK_CRUMBLE_1, {
        rollOffMaxDistance = 200,
        position = position
    })
    puffDust(position)
end

function self.handleStalactiteDrop(_, p107) -- line: 1884
    -- upvalues: AudioManager (copy), KnitClient2 (copy), TweenService (copy), Workspace (copy), Halloween2024BossConfigs (copy), GameSound (copy), v4 (copy), makeFloorDisc (copy), puffDust (copy), dropCeilingDebris (copy), crashStalactite (copy)
    local Stalactites = Halloween2024BossConfigs.Stalactites
    local positions, delays = p107.positions, p107.delays
    local v212 = Stalactites.RUMBLE_TIME + (if #delays > 0 then math.max(unpack(delays)) else 0) + Stalactites.FALL_TIME

    AudioManager:playAudio(GameSound.ROCK_RUMBLE, {
        volumeMultiplier = 2
    })

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame.Position
    end

    if CurrentCamera == nil then
        CurrentCamera = Vector3.new(0, 0, 0)
    end

    KnitClient2.Controllers.ScreenShakeController:shake(CurrentCamera, Vector3.new(0, -1, 0), {
        magnitude = 0.8,
        cycles = math.ceil(v212 * 8),
        duration = v212
    })
    task.spawn(function() -- line: 1909
        -- upvalues: positions (copy), v212 (copy), Workspace (copy), puffDust (copy), dropCeilingDebris (copy)
        local v214 = Random.new()
        local v215 = os.clock() + v212

        while os.clock() < v215 do
            for _ = 1, math.min(3, #positions) do
                local v217 = positions[v214:NextInteger(0, #positions - 1) + 1]

                dropCeilingDebris(v217 + Vector3.new(v214:NextNumber(-4, 4), 0, v214:NextNumber(-4, 4)))
                puffDust(v217)
            end

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.Focus.Position
            end

            if CurrentCamera then
                dropCeilingDebris(CurrentCamera + Vector3.new(v214:NextNumber(-30, 30), 0, v214:NextNumber(-30, 30)))
            end

            task.wait(0.4)
        end
    end)

    local function v222(p108, p109) -- line: 1931
        -- upvalues: Stalactites (copy), positions (copy), delays (copy), TweenService (copy), v4 (copy), makeFloorDisc (copy), crashStalactite (copy)
        local RUMBLE_TIME = Stalactites.RUMBLE_TIME
        local v223 = delays[p109 + 1]

        if v223 == nil then
            v223 = 0
        end

        local v224 = RUMBLE_TIME + v223 + Stalactites.FALL_TIME
        local v225 = Stalactites.RUMBLE_TIME + Stalactites.FALL_TIME

        task.delay(v224 - v225, function() -- line: 1940
            -- upvalues: p108 (copy), v225 (copy), Stalactites (copy), TweenService (copy), v4 (copy), makeFloorDisc (copy)
            local v226 = makeFloorDisc(p108, Stalactites.CRUSH_RADIUS, v4, Enum.Material.Neon)

            v226.Transparency = 1
            TweenService:Create(v226, TweenInfo.new(v225), {
                Transparency = 0.3
            }):Play()
            task.delay(v225, function() -- line: 1946
                -- upvalues: v226 (copy)
                return v226:Destroy()
            end)
        end)
        task.delay(v224, function() -- line: 1951
            -- upvalues: p108 (copy), positions (copy), crashStalactite (copy)
            return crashStalactite(p108, if #positions > 7 then 1.2 else 2.5)
        end)
    end

    for v228, v229 in positions do
        v222(v229, v228 - 1, positions)
    end
end

function self.handleWebStorm(p110, p111) -- line: 1959
    -- upvalues: Flamework (copy), AnnouncementVariant (copy), AudioManager (copy), Maid (copy), make (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy), GameSound (copy), b44cff (copy), playWebCone (copy)
    local v230 = p110:getBossModel()
    local Humanoid

    if v230 ~= nil then
        Humanoid = v230:FindFirstChildWhichIsA("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid:FindFirstChildWhichIsA("Animator")
        end
    else
        Humanoid = v230
    end

    if not (v230 and Humanoid) then
        return nil
    end

    local webStormMaid = p110.webStormMaid

    if webStormMaid ~= nil then
        webStormMaid:DoCleaning()
    end

    local v231 = Maid.new()

    p110.webStormMaid = v231

    local WebStorm = Halloween2024BossConfigs.WebStorm
    local landingCFrame, endTime = p111.landingCFrame, p111.endTime
    local v232 = p110:fadeOutBoss()

    GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_WEB_CAST_SKY, {
        looped = false
    })
    p110:castWebUp(v230)

    for _, v233 in p111.sprays do
        task.delay(v233.fireTime - WebStorm.HINT_TIME - Workspace:GetServerTimeNow(), function() -- line: 1990
            -- upvalues: p110 (copy), v231 (copy), v233 (copy), AudioManager (copy), GameSound (copy)
            if p110.webStormMaid ~= v231 then
                return nil
            end

            AudioManager:playAudio(GameSound.SPIDER_QUEEN_BOSS_SHRIEK, {
                rollOffMaxDistance = 400,
                playbackSpeedMultiplier = 0.55,
                volumeMultiplier = 0.6,
                fadeInTime = 0.3,
                position = v233.origin
            })
        end)
        task.delay(v233.fireTime - WebStorm.WINDUP - Workspace:GetServerTimeNow(), function() -- line: 2003
            -- upvalues: p110 (copy), v231 (copy), WebStorm (copy), v233 (copy), AudioManager (copy), make (copy), Workspace (copy), GameSound (copy), playWebCone (copy)
            if p110.webStormMaid ~= v231 then
                return nil
            end

            AudioManager:playAudio(GameSound.SPIDER_WEB_BRIDGE_FIRE, {
                rollOffMaxDistance = 400,
                volumeMultiplier = 2,
                position = v233.origin
            })

            local t18 = {
                Name = "WebStormSprayOrigin",
                Size = Vector3.new(1, 1, 1)
            }

            t18.Position = v233.origin + Vector3.new(0, 3, 0)
            t18.Transparency = 1
            t18.Anchored = true
            t18.CanCollide = false
            t18.CanQuery = false
            t18.CanTouch = false
            t18.Parent = Workspace

            local v234 = make("Part", t18)

            v231:GiveTask(v234)
            task.delay(WebStorm.WINDUP + 1, function() -- line: 2029
                -- upvalues: v234 (copy)
                return v234:Destroy()
            end)
            playWebCone(v233.origin, make("Attachment", {
                Parent = v234
            }), v233.direction, WebStorm.CONE_ANGLE / 2, v233.range, WebStorm.WINDUP)
        end)
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/announcement/announcement-controller@AnnouncementController"):sendAnnouncement(AnnouncementVariant.countdown({
        message = "DODGE!",
        important = true,
        endTime = endTime,
        duration = endTime - Workspace:GetServerTimeNow(),
        themeColor = b44cff
    }))
    task.delay(endTime - Workspace:GetServerTimeNow(), function() -- line: 2046
        -- upvalues: p110 (copy), v230 (copy), Humanoid (ref), v231 (copy), landingCFrame (copy), v232 (copy)
        if p110.webStormMaid ~= v231 then
            return nil
        end

        v231:DoCleaning()
        p110.webStormMaid = nil
        p110:dropFromCeiling(v230, Humanoid, landingCFrame, v232)
    end)
end

function self.dropFromCeiling(_, p113, p114, p115, p116) -- line: 2055
    -- upvalues: AudioManager (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy), GameSound (copy)
    local PrimaryPart = p113.PrimaryPart

    if PrimaryPart then
        PrimaryPart.CFrame = p115 + Vector3.new(0, Halloween2024BossConfigs.RELOCATE_Y_HEIGHT_OFFSET, 0)
        TweenService:Create(PrimaryPart, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            CFrame = p115
        }):Play()
    end

    if p116 ~= nil then
        p116()
    end

    GameAnimationUtil:playAnimation(p114, AnimationType.SPIDER_QUEEN_LANDING, {
        looped = false
    })
    task.delay(0.45, function() -- line: 2072
        -- upvalues: p115 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.BLOCK_KICKER_KIT_STOMP, {
            volumeMultiplier = 3,
            rollOffMaxDistance = 400,
            rollOffMinDistance = 60,
            looped = false,
            position = p115.Position
        })
    end)
end

function self.handleCeilingHang(p117, p118) -- line: 2082
    -- upvalues: AudioManager (copy), Linear (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy), v3 (copy), v4 (copy), makeFloorDisc (copy)
    local v235 = p117:getBossModel()

    if not v235 then
        return nil
    end

    local CeilingHang = Halloween2024BossConfigs.CeilingHang
    local Humanoid = v235:FindFirstChildWhichIsA("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChildWhichIsA("Animator")
    end

    local Position = v235:GetPivot().Position

    if p118.state == "rise" then
        local ceilingHangMaid = p117.ceilingHangMaid

        if ceilingHangMaid ~= nil then
            ceilingHangMaid:DoCleaning()
        end

        local v236 = Maid.new()

        p117.ceilingHangMaid = v236

        if Humanoid then
            GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_WEB_CAST_SKY, {
                looped = false
            })
        end

        AudioManager:playAudio(GameSound.SPIDER_WEB_BLOCK_CREATED, {
            rollOffMaxDistance = 300,
            position = v235:GetPivot().Position
        })

        local PrimaryPart = v235.PrimaryPart

        if PrimaryPart then
            v236:GiveTask(p117:attachHangThread(PrimaryPart, PrimaryPart.Position))
        end

        return nil
    end

    if p118.state == "drop" then
        local ceilingHangMaid = p117.ceilingHangMaid

        p117.ceilingHangMaid = nil

        if Humanoid then
            GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_LANDING, {
                looped = false
            })
        end

        task.delay(CeilingHang.DROP_DURATION, function() -- line: 2127
            -- upvalues: ceilingHangMaid (copy)
            local v237 = ceilingHangMaid

            if ceilingHangMaid ~= nil then
                v237 = ceilingHangMaid:DoCleaning()
            end

            return v237
        end)

        return nil
    end

    local v238 = p118.targets or {}

    if p118.state == "venomRain" then
        for v239, v240 in v238 do
            local v241 = v239 - 1

            task.delay(v241 * CeilingHang.VENOM_TIER_INTERVAL, function() -- line: 2140
                -- upvalues: CeilingHang (copy), Position (copy), v240 (copy), AudioManager (copy), Linear (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), GameSound (copy), EffectUtil (copy), v3 (copy), makeFloorDisc (copy)
                local v242 = makeFloorDisc(v240, CeilingHang.VENOM_RADIUS, v3, Enum.Material.ForceField)

                AudioManager:playAudio(GameSound.GOO_SPIT, {
                    rollOffMinDistance = 40,
                    rollOffMaxDistance = 300,
                    volumeMultiplier = 1,
                    position = Position
                })

                local v243 = make("Part", {
                    Size = Vector3.new(2, 2, 2),
                    Anchored = true,
                    CanCollide = false,
                    CanQuery = false,
                    CanTouch = false,
                    Shape = Enum.PartType.Ball,
                    Material = Enum.Material.Neon,
                    Color = v3,
                    Position = Position,
                    Parent = Workspace
                })

                default2(CeilingHang.VENOM_FLIGHT_TIME, Linear, function(p119) -- line: 2161
                    -- upvalues: v243 (copy), Position (copy), v240 (copy)
                    v243.Position = Position:Lerp(v240, p119)
                end)
                task.delay(CeilingHang.VENOM_FLIGHT_TIME, function() -- line: 2165
                    -- upvalues: v242 (copy), v243 (copy), v240 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                    v243:Destroy()
                    v242:Destroy()

                    local clone = ReplicatedStorage.Assets.Effects.TrapperVenomBurst:Clone()

                    clone.Position = v240
                    clone.Parent = Workspace
                    EffectUtil:playEffects({
                        clone
                    }, nil, {
                        destroyAfterSec = 2,
                        sizeMultiplier = 1.5
                    })
                    AudioManager:playAudio(GameSound.GOO_SPLAT, {
                        rollOffMinDistance = 40,
                        rollOffMaxDistance = 200,
                        position = v240
                    })
                end)
            end)
        end

        return nil
    end

    if #v238 == 0 then
        return nil
    end

    AudioManager:playAudio(GameSound.SPIDER_ATTACK_1, {
        rollOffMaxDistance = 300,
        position = Position
    })

    for _, v244 in v238 do
        local v245 = makeFloorDisc(v244, CeilingHang.BARRAGE_MARK_RADIUS, v4, Enum.Material.ForceField)

        task.delay(CeilingHang.BARRAGE_WINDUP + 0.3, function() -- line: 2198
            -- upvalues: v245 (copy)
            return v245:Destroy()
        end)
    end
end

function self.handleCeilingAmbush(p120, p121) -- line: 2203
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Maid (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy), b44cff (copy), v4 (copy), makeFloorDisc (copy)
    local v246 = p120:getBossModel()

    if not v246 then
        return nil
    end

    local CeilingAmbush = Halloween2024BossConfigs.CeilingAmbush
    local Humanoid = v246:FindFirstChildWhichIsA("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChildWhichIsA("Animator")
    end

    if p121.state == "climb" then
        local ceilingAmbushMaid = p120.ceilingAmbushMaid

        if ceilingAmbushMaid ~= nil then
            ceilingAmbushMaid:DoCleaning()
        end

        local v247 = Maid.new()

        p120.ceilingAmbushMaid = v247

        if Humanoid then
            GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_WEB_CAST_SKY, {
                looped = false
            })
        end

        p120:castWebUp(v246)

        local v248 = p120:fadeOutBoss()

        if v248 then
            v247:GiveTask(v248)
        end

        local arenaMin, arenaMax = p121.arenaMin, p121.arenaMax
        local v249 = if p121.targetUserId == nil then nil else Players:GetPlayerByUserId(p121.targetUserId)
        local v250 = makeFloorDisc(Vector3.new(0, 0, 0), CeilingAmbush.RADIUS, Color3.fromRGB(40, 0, 60), Enum.Material.SmoothPlastic)

        v250.Transparency = 0.35
        v250.Name = "ArachneShadow"
        v247:GiveTask(v250)
        make("Highlight", {
            FillTransparency = 1,
            OutlineTransparency = 0,
            OutlineColor = b44cff,
            DepthMode = Enum.HighlightDepthMode.Occluded,
            Parent = v250
        })

        local v251 = AudioManager:playAudio(GameSound.SPIDER_QUEEN_SPIDERLING_RUN_LOOP, {
            looped = true,
            playbackSpeedMultiplier = 0.8,
            parent = v250
        })

        v247:GiveTask(function() -- line: 2254
            -- upvalues: v251 (copy)
            local v252 = v251

            if v251 ~= nil then
                v252 = v251:Stop()
            end

            return v252
        end)
        v247:GiveTask(RunService.RenderStepped:Connect(function() -- line: 2261
            -- upvalues: CeilingAmbush (copy), arenaMin (copy), arenaMax (copy), v250 (copy), v249 (copy)
            local v253 = v249

            if v249 ~= nil then
                v253 = v249.Character
            end

            local v254 = if v253 == nil then v253 else v253:FindFirstChildWhichIsA("Humanoid")

            if not (v253 and v254) then
                return nil
            end

            local v256 = v253:GetPivot().Position - Vector3.new(0, v254.HipHeight + 1, 0)

            if arenaMin and arenaMax then
                v256 = CeilingAmbush.clampToArena(v256, arenaMin, arenaMax)
            end

            v250.CFrame = CFrame.new(v256 + Vector3.new(0, 0.2, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
        end))

        return nil
    end

    local ceilingAmbushMaid = p120.ceilingAmbushMaid
    local position = p121.position

    if not (ceilingAmbushMaid and position) then
        return nil
    end

    ceilingAmbushMaid:DoCleaning()

    local v259 = makeFloorDisc(position, CeilingAmbush.RADIUS, v4, Enum.Material.ForceField)

    TweenService:Create(v259, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Transparency = 0.7
    }):Play()
    AudioManager:playAudio(GameSound.SPIDER_QUEEN_BOSS_SHRIEK, {
        rollOffMaxDistance = 300,
        position = position
    })

    if Humanoid then
        GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_LANDING, {
            looped = false
        })
    end

    task.delay(CeilingAmbush.DROP_DELAY, function() -- line: 2309
        -- upvalues: position (copy), v259 (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        v259:Destroy()
        AudioManager:playAudio(GameSound.SPIKE_ERUPT, {
            rollOffMaxDistance = 300,
            position = position
        })
        KnitClient2.Controllers.ScreenShakeController:shake(position, Vector3.new(0, -1, 0), {
            zMagnitude = 2,
            magnitude = 2,
            cycles = 4,
            duration = 0.25
        })

        local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()

        clone:PivotTo(CFrame.new(position))
        clone.Parent = Workspace
        EffectUtil:playEffects(clone:GetChildren(), nil, {
            destroyAfterSec = 1,
            sizeMultiplier = 2
        })
        task.delay(1, function() -- line: 2328
            -- upvalues: clone (copy)
            return clone:Destroy()
        end)
    end)
end

function self.routeBossAction(p122, p123, p124) -- line: 2333
    -- upvalues: Halloween2024BossAction (copy)
    if p123 == Halloween2024BossAction.WEB_PULL then
        p122:handleWebPull(p124)
    elseif p123 == Halloween2024BossAction.WEB_DEPLOY then
        p122:handleWebDeploy(p124)
    elseif p123 == Halloween2024BossAction.WEB_SHOOT then
        p122:handleWebShoot(p124)
    elseif p123 == Halloween2024BossAction.WEB_RELEASE then
        p122:handleWebRelease(p124)
    elseif p123 == Halloween2024BossAction.LEG_SPIKE then
        p122:handleLegSpike(p124)
    elseif p123 == Halloween2024BossAction.RELOCATE then
        p122:handleRelocation(p124)
    elseif p123 == Halloween2024BossAction.SLICE then
        p122:handleSlice(p124)
    elseif p123 == Halloween2024BossAction.VOID_GAME then
        p122:handleVoidGame(p124)
    elseif p123 == Halloween2024BossAction.SLASH then
        p122:handleSlash(p124)
    elseif p123 == Halloween2024BossAction.CEILING_AMBUSH then
        p122:handleCeilingAmbush(p124)
    elseif p123 == Halloween2024BossAction.CEILING_HANG then
        p122:handleCeilingHang(p124)
    elseif p123 == Halloween2024BossAction.STALACTITE_DROP then
        p122:handleStalactiteDrop(p124)
    elseif p123 == Halloween2024BossAction.WEB_STORM then
        p122:handleWebStorm(p124)
    elseif p123 == Halloween2024BossAction.VENOM_SPIT then
        p122:handleVenomSpit(p124)
    elseif p123 == Halloween2024BossAction.BROOD_FRENZY then
        p122:handleBroodFrenzy()
    elseif p123 == Halloween2024BossAction.ROOF_STALACTITE then
        p122:handleRoofStalactite(p124)
    end
end

function self.disableLocalPlayerActions(_) -- line: 2401
    -- upvalues: Maid (copy), ClientSyncEvents (copy)
    local v260 = Maid.new()

    v260:GiveTask(ClientSyncEvents.SwordSwing:connect(function(p126) -- line: 2403
        p126:setCancelled(true)
    end))
    v260:GiveTask(ClientSyncEvents.StartLaunchProjectile:connect(function(p127) -- line: 2406
        p127:setCancelled(true)
    end))
    v260:GiveTask(ClientSyncEvents.BeginProjectileTargeting:connect(function(p128) -- line: 2409
        p128:setCancelled(true)
    end))
    v260:GiveTask(ClientSyncEvents.StartConsuming:connect(function(p129) -- line: 2412
        p129:setCancelled(true)
    end))

    return v260
end

function self.castWebUp(p130, p131) -- line: 2417
    -- upvalues: AudioManager (copy), make (copy), Workspace (copy), BedwarsImageId (copy), Halloween2024BossConfigs (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.SPIDER_WEB_BLOCK_CREATED, {
        rollOffMinDistance = 150,
        rollOffMaxDistance = 300,
        position = p131:GetPivot().Position
    })

    local v261 = p131:FindFirstChild("RightGripAttachment", true)

    if not v261 then
        return nil
    end

    local t19 = {
        Name = "WebPart",
        Anchored = true,
        Size = Vector3.new(1, 1, 1),
        Parent = Workspace
    }

    t19.CFrame = p131:GetPivot() + Vector3.new(0, Halloween2024BossConfigs.RELOCATE_Y_HEIGHT_OFFSET, 0)
    t19.CanCollide = false
    t19.Transparency = 1

    local v262 = make("Part", t19)

    p130:fadeBeam(make("Beam", {
        FaceCamera = true,
        TextureSpeed = 0.5,
        Parent = v262,
        Attachment0 = make("Attachment", {
            Parent = v262
        }),
        Attachment1 = v261,
        Texture = BedwarsImageId.WEB_FLAT,
        TextureMode = Enum.TextureMode.Stretch,
        Transparency = NumberSequence.new(0)
    }), Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION, "OUT")
    task.delay(Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION, function() -- line: 2454
        -- upvalues: v262 (copy)
        return v262:Destroy()
    end)
end

function self.fadeBeam(_, p133, p134, p135) -- line: 2458
    -- upvalues: Maid (copy), RunService (copy)
    local v263 = Maid.new()
    local n7 = 0

    v263:GiveTask(RunService.Heartbeat:Connect(function(p136) -- line: 2461
        -- upvalues: p133 (copy), p134 (copy), p135 (copy), v263 (copy), n7 (ref)
        n7 += p136

        if n7 >= p134 then
            v263:DoCleaning()

            return nil
        end

        local v264 = if p135 == "IN" then 1 - n7 / p134 else n7 / p134

        p133.Transparency = NumberSequence.new(v264)
    end))
end

function self.getBossModel(_) -- line: 2471
    -- upvalues: CollectionService (copy)
    local SpiderBoss = CollectionService:GetTagged("SpiderBoss")

    return if #SpiderBoss ~= 0 then SpiderBoss[1] else nil
end

function self.handleSlash(p138, _) -- line: 2478
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), WeldUtil (copy)
    local v265 = p138:getBossModel()

    if not v265 then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Misc.LongSpiderQueenSlice:Clone()

    task.delay(5, function() -- line: 2484
        -- upvalues: clone (copy)
        if clone ~= nil then
            clone:Destroy()
        end
    end)

    local Humanoid = v265:FindFirstChild("Humanoid")

    if Humanoid then
        Humanoid:AddAccessory(clone)
    end

    WeldUtil:weldCharacterAccessories(v265)

    local v266 = if Humanoid == nil then Humanoid else Humanoid:FindFirstChildWhichIsA("Animator")

    if not (Humanoid and v266) then
        return nil
    end

    local v267 = GameAnimationUtil:playAnimation(v266, AnimationType.HEAVENLY_SWORD_CHARGE, {
        looped = false
    })
    local v268 = v267

    if not (v267 and (if v267 == nil then v267 else v267.Length) > 0) then
        return
    end

    if v267 ~= nil then
        v267:AdjustSpeed(v267.Length / 3)
    end

    task.wait(2.5)

    local v269 = GameAnimationUtil:playAnimation(v266, AnimationType.SWORD_SWING_1, {
        looped = false
    })

    v268 = v269
    AudioManager:playAudio(GameSound.LIGHT_SWORD_ATTACK, {
        position = nil,
        rollOffMaxDistance = 220
    })

    if v269 ~= nil then
        v269:AdjustSpeed(0.5)
    end

    task.delay(1.35, function() -- line: 2532
        -- upvalues: v266 (copy), v268 (ref), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.INFERNAL_SWORD_ATTACK, {
            position = nil,
            rollOffMaxDistance = 220
        })
        v268 = GameAnimationUtil:playAnimation(v266, AnimationType.SWORD_SWING_2, {
            looped = false
        })

        local v270 = v268

        if v270 ~= nil then
            v270:AdjustSpeed(0.6)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
