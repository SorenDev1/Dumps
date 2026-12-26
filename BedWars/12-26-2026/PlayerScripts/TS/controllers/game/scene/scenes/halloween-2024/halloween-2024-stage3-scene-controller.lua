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

    local v32 = table.create(#v25)

    for v33, v34 in v25 do
        v32[v33] = v26(v34, v33 - 1, v25)
    end

    local v35 = TweenInfo.new(p15, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)

    TweenService:Create(v23, v35, {
        CFrame = v19 + Vector3.new(0, 1, 0)
    }):Play()
    TweenService:Create(v24, v35, {
        Width1 = math.tan((math.rad(p13))) * p14 * 2
    }):Play()
    task.delay(math.max(p15 - 1, 0), function() -- line: 328
        -- upvalues: p15 (copy), v16 (copy), v24 (copy), v32 (copy), RunService (copy), TweenService (copy)
        local elapsed = os.clock()
        local v38 = math.min(p15, 1)

        v16:GiveTask(RunService.Heartbeat:Connect(function() -- line: 331
            -- upvalues: elapsed (copy), v38 (copy), v24 (copy)
            v24.Transparency = NumberSequence.new((math.min((os.clock() - elapsed) / v38, 1)))
        end))

        local function v40(p18, p19) -- line: 334
            -- upvalues: TweenService (copy)
            local tip, tipPosition = p18.tip, p18.tipPosition

            task.delay(p19 * 0.03, function() -- line: 337
                -- upvalues: tip (copy), tipPosition (copy), TweenService (copy)
                TweenService:Create(tip, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = CFrame.new(tipPosition)
                }):Play()
            end)
        end

        for v41, v42 in v32 do
            local v43 = v41 - 1
            local tip, tipPosition = v42.tip, v42.tipPosition

            task.delay(v43 * 0.03, function() -- line: 337
                -- upvalues: tip (copy), tipPosition (copy), TweenService (copy)
                TweenService:Create(tip, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = CFrame.new(tipPosition)
                }):Play()
            end)
        end
    end)
    task.delay(p15, function() -- line: 348
        -- upvalues: v20 (copy), v32 (copy), TweenService (copy)
        for _, v44 in v32 do
            TweenService:Create(v44.tip, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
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

    local v45 = make("Part", t4)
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
    clone.Parent = v45
    task.delay(p21, function() -- line: 399
        -- upvalues: v45 (copy), clone (copy)
        clone.Enabled = false
        task.delay(8, function() -- line: 401
            -- upvalues: v45 (copy)
            return v45:Destroy()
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
            local v48 = p25:disableLocalPlayerActions()

            p25.stunnedMaid:GiveTask(v48)

            local v49 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if not v49 then
                default.Warn("Halloween2024Stage3SceneController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

                return nil
            end

            local v50 = src2.mount(src2.createElement(ImageOverlay, {
                FrameTransparency = 0.5,
                Image = BedwarsImageId.COB_WEB_FRAME,
                FadeOutDelay = Halloween2024BossConfigs.WEB_PULL_DURATION - 1
            }), v49)

            AudioManager:playAudio(GameSound.LASSO_HIT)
            p25.stunnedMaid:GiveTask(function() -- line: 463
                -- upvalues: v50 (copy), src2 (copy)
                src2.unmount(v50)
            end)
            p25.stunnedMaid:GiveTask(p25:watchWebEscape(v49))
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
        local v51 = AudioManager:playAudioPlayer(GameSound.HALLOWEEN_BOSS_AMBIENT_LOOP, {
            fadeInTime = 10,
            looped = true,
            volumeMultiplier = 0.55
        })

        if v51 then
            table.insert(p25.musicTracks, v51)
        end

        local v52 = AudioManager:playAudioPlayer(GameSound.SPIDER_QUEEN_BOSS_MUSIC, {
            fadeInTime = 6,
            looped = true,
            bus = BedWarsAudioBuses.MATCH_MUSIC
        })

        if v52 then
            table.insert(p25.musicTracks, v52)
        end

        local v53 = EntityUtil:getEntity(p27)

        p25:delayForScene(1.5, function() -- line: 504
            -- upvalues: v53 (copy), ColorUtil (copy), KnitClient2 (copy)
            if v53 then
                KnitClient2.Controllers.BossBarController:mountEntityBossBar(v53, {
                    DisplayName = "Spider Queen",
                    Gradient = ColorSequence.new(ColorUtil.hexColor(14695102), ColorUtil.hexColor(16283135))
                })
            end
        end)

        local v54 = p27:WaitForChild("Humanoid", 5)

        if not v54 then
            default.Warn("Halloween2024Stage3SceneController: \"Humanoid\" did not appear under " .. p27:GetFullName())

            return nil
        end

        local v55 = v54:WaitForChild("Animator", 5)

        if v55 then
            local v56 = GameAnimationUtil:playAnimation(v55, AnimationType.SPIDER_QUEEN_IDLE, {
                looped = true
            })

            if v56 then
                v56.Priority = Enum.AnimationPriority.Idle
            end

            GameAnimationUtil:playAnimation(v55, AnimationType.LARGE_FALL_1, {
                looped = false
            })
            task.delay(0.45, function() -- line: 531
                -- upvalues: p27 (copy), v53 (copy), AudioManager (copy), GameSound (copy)
                if not v53 then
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

        default.Warn("Halloween2024Stage3SceneController: \"Animator\" did not appear under " .. v54:GetFullName())

        return nil
    end))

    local clone

    p25.sceneMaid:GiveTask(function() -- line: 551
        -- upvalues: clone (ref)
        local v57 = clone

        if v57 ~= nil then
            v57 = v57:Destroy()
        end

        return v57
    end)

    local v58

    p25.sceneMaid:GiveTask(EntityDamageEventZap.On(function(p28, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 559
        -- upvalues: p25 (copy), clone (ref), v58 (ref), MonsterType (copy)
        if p28:GetAttribute("MonsterType") ~= MonsterType.HALLOWEEN_SPIDER_BOSS then
            return nil
        end

        local v59 = p25:getBossModel()

        if v59 ~= nil then
            v59 = v59:GetPivot()
        end

        v58 = v59

        local v60 = clone

        if v60 then
            local v61 = clone

            if v61 ~= nil then
                v61 = v61.Name
            end

            v60 = v61 == p28.Name
        end

        if v60 then
            return nil
        end

        clone = p28:Clone()
    end))
    p25.sceneMaid:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p42) -- line: 582
        -- upvalues: p25 (copy), clone (ref), v58 (ref), Flamework (copy), AudioManager (copy), Workspace (copy), BedwarsAppIds (copy), AnimationType (copy), GameAnimationUtil (copy), MonsterType (copy), GameSound (copy)
        if p42.entityInstance:GetAttribute("MonsterType") ~= MonsterType.HALLOWEEN_SPIDER_BOSS or not clone then
            return nil
        end

        if v58 then
            clone:PivotTo(v58)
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

            local v63 = GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_DEATH, {
                looped = false
            })

            if v63 ~= nil then
                v63.Stopped:Connect(function() -- line: 610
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

        local v64 = RaycastParams.new()

        v64.FilterType = Enum.RaycastFilterType.Include
        v64.FilterDescendantsInstances = { Workspace.Terrain }

        local v65 = Workspace:Raycast(Base.Position + Vector3.new(0, 5, 0), Vector3.new(0, -30, 0), v64)
        local v66 = if v65 then v65.Position.Y else Base.Position.Y - Base.Size.Y / 2

        Base.Size = Vector3.new(Base.Size.X, 0.4, Base.Size.Z)
        Base.CFrame = Base.CFrame + Vector3.new(0, v66 + 0.2 + 0.05 - Base.Position.Y, 0)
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
            local v71 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)

            TweenService:Create(Base, v71, {
                Transparency = 1
            }):Play()
            TweenService:Create(Union, v71, {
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
        local function v72(p46) -- line: 684
            return p46:DoCleaning()
        end

        for _, v73 in stunnedPlayersMaid do
            v73:DoCleaning()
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

    local function v74(p48) -- line: 706
        p48:Stop()
        p48:Destroy()
    end

    for v75, v76 in musicTracks do
        local _ = v75 - 1

        v76:Stop()
        v76:Destroy()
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

    local v77 = AudioManager:playAudioPlayer(GameSound.CAVE_AMBIENCE, {
        volumeMultiplier = 1.2,
        looped = true
    })

    p50.caveAmbience = v77
    table.insert(p50.musicTracks, v77)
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
    local v78 = Maid.new()
    local v79 = p53:getBossModel()

    if not v79 then
        return nil
    end

    local PrimaryPart = v79.PrimaryPart
    local Humanoid = v79:FindFirstChildWhichIsA("Humanoid")
    local v80 = if Humanoid == nil then Humanoid else Humanoid:FindFirstChildWhichIsA("Animator")

    if not (Humanoid and v80) then
        return nil
    end

    local v81 = GameAnimationUtil:playAnimation(v80, AnimationType.SPIDER_QUEEN_WEB_SPRAY, {
        fadeInTime = 0.1,
        looped = false,
        speed = 1.5
    })

    task.delay(1, function() -- line: 766
        -- upvalues: v81 (copy)
        local v82 = v81

        if v81 ~= nil then
            v82 = v81:Stop(0.3)
        end

        return v82
    end)
    AudioManager:playAudio(GameSound.SPIDER_WEB_BRIDGE_FIRE, {
        rollOffMaxDistance = 400,
        volumeMultiplier = 2,
        position = PrimaryPart:GetPivot().Position
    })

    local v83 = RaycastParams.new()

    v83.FilterType = Enum.RaycastFilterType.Include
    v83:AddToFilter(Workspace.Terrain)

    local v84 = GameQueryUtil:raycast(PrimaryPart.Position + Vector3.new(0, 10, 0), Vector3.new(0, -100, 0), v83)

    if not v84 then
        return nil
    end

    local v85 = make("Attachment", {
        Position = Vector3.new(0, 3, -4),
        Parent = PrimaryPart
    })

    v78:GiveTask(v85)

    local v86 = 360 / p54.webSegments
    local v87 = (v86 + p54.additionalViewAngle) / 2
    local n1 = 0
    local v88 = false

    while true do
        if v88 then
            n1 += 2
        else
            v88 = true
        end

        if n1 < p54.webSegments then
            local v90 = CFrame.Angles(0, math.rad(n1 * v86 + p54.angleOffset), 0):VectorToWorldSpace(PrimaryPart.CFrame.LookVector)

            playWebCone(v84.Position, v85, v90, v87, p54.pullDistance, Halloween2024BossConfigs.WEB_PULL_DELAY)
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
        -- upvalues: v78 (copy)
        v78:DoCleaning()
    end)
end

function self.handleWebPull(p55, p56) -- line: 824
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), BedwarsImageId (copy), Halloween2024BossConfigs (copy), GameSound (copy)
    local v91 = Maid.new()
    local v92 = p55:getBossModel()
    local v93 = if v92 == nil then v92 else v92.PrimaryPart

    if not (v92 and v93) or #p56.targets == 0 then
        return nil
    end

    local v94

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
        v94 = make("Part", t9)
        v91:GiveTask(v94)
    else
        v94 = v93
    end

    local v95

    if p56.anchor then
        v95 = function() -- line: 860
        end
    else
        v95 = p55:playWebReel(v92)
    end

    v91:GiveTask(v95)

    local v96 = #p56.targets

    local function v97() -- line: 863
        -- upvalues: v95 (ref), v96 (ref)
        v96 -= 1

        if v96 <= 0 then
            v95()
        end
    end

    for _, v98 in p56.targets do
        local Character = v98.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if Character then
            local v99 = Maid.new()

            v91:GiveTask(v99)

            local v100 = make("Attachment", {
                Parent = Character
            })

            v99:GiveTask(v100)

            local v101 = make("Attachment", {
                Parent = v94
            })

            v99:GiveTask(v101)
            v99:GiveTask((make("Beam", {
                FaceCamera = true,
                TextureSpeed = 0.5,
                Parent = Character,
                Attachment0 = v100,
                Attachment1 = v101,
                Texture = BedwarsImageId.WEB_FLAT,
                TextureMode = Enum.TextureMode.Stretch,
                Transparency = NumberSequence.new(0)
            })))

            if v98 == Players.LocalPlayer then
                local localPlayerStunnedSignal = p55.localPlayerStunnedSignal

                if localPlayerStunnedSignal ~= nil then
                    localPlayerStunnedSignal:Fire(true)
                end

                v99:GiveTask(function() -- line: 905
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

            if v98 ~= Players.LocalPlayer then
                local v102 = make("BillboardGui", {
                    StudsOffset = Vector3.new(0, 4, 0),
                    AlwaysOnTop = true,
                    Size = UDim2.fromOffset(110, 110),
                    Parent = Character
                })

                v99:GiveTask(v102)
                make("ImageLabel", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    Image = BedwarsImageId.BOW_ARROW_ICON_SOLID,
                    Parent = v102
                })
                TweenService:Create(make("UIScale", {
                    Scale = 0.8,
                    Parent = v102
                }), TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    Scale = 1.15
                }):Play()
            end

            local stunnedPlayersMaid = p55.stunnedPlayersMaid

            if stunnedPlayersMaid ~= nil then
                stunnedPlayersMaid[v98.UserId] = v99
            end

            v99:GiveTask(v97)
            v99:GiveTask(function() -- line: 948
                -- upvalues: p55 (copy), v98 (copy), v99 (copy)
                local stunnedPlayersMaid = p55.stunnedPlayersMaid

                if stunnedPlayersMaid ~= nil then
                    stunnedPlayersMaid = stunnedPlayersMaid[v98.UserId]
                end

                if stunnedPlayersMaid == v99 then
                    p55.stunnedPlayersMaid[v98.UserId] = nil
                end
            end)
        end
    end

    v91:GiveTask(task.delay(Halloween2024BossConfigs.WEB_PULL_DURATION, function() -- line: 961
        -- upvalues: v91 (copy)
        v91:DoCleaning()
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
        local v104 = (os.clock() - elapsed) * 3.141592653589793 * 2 * 1
        local v105 = math.sin(v104)
        local v107 = math.sin(v104 + 3.141592653589793)
        local v108 = v105 * 15

        if v108 == nil then
            v108 = 0
        end

        local Waist = t10.Waist

        if Waist then
            Waist.Transform = CFrame.Angles(0.2617993877991494, math.rad(v108), 0)
        end

        local v109 = v105 * 60 + 55
        local n2 = 0
        local RightShoulder = t10.RightShoulder

        if RightShoulder then
            RightShoulder.Transform = CFrame.Angles(math.rad(v109), math.rad(n2), 0)
        end

        local v110 = 50 - v105 * 45
        local n3 = 0
        local RightElbow = t10.RightElbow

        if RightElbow then
            RightElbow.Transform = CFrame.Angles(math.rad(v110), math.rad(n3), 0)
        end

        local v111 = v107 * 60 + 55
        local n4 = 0
        local LeftShoulder = t10.LeftShoulder

        if LeftShoulder then
            LeftShoulder.Transform = CFrame.Angles(math.rad(v111), math.rad(n4), 0)
        end

        local v112 = 50 - v107 * 45
        local n5 = 0
        local LeftElbow = t10.LeftElbow

        if LeftElbow then
            LeftElbow.Transform = CFrame.Angles(math.rad(v112), math.rad(n5), 0)
        end
    end)
    local v113 = false

    return function() -- line: 997
        -- upvalues: t10 (copy), connection (copy), v113 (ref)
        if v113 then
            return nil
        end

        v113 = true
        connection:Disconnect()

        local function v114(p59) -- line: 1003
            p59.Transform = CFrame.new()

            return p59.Transform
        end

        for _, v115 in t10 do
            v115.Transform = CFrame.new()

            local _ = v115.Transform
        end
    end
end

function self.watchWebEscape(_, p61) -- line: 1012
    -- upvalues: AudioManager (copy), Maid (copy), src2 (copy), UserInputService (copy), default3 (copy), Halloween2024BossConfigs (copy), GameSound (copy), WebEscapeMeter (copy)
    local v116 = Maid.new()
    local v117, v118 = src2.createBinding(0)
    local v119, v120 = src2.createBinding(1)
    local v121 = src2.mount(src2.createElement(WebEscapeMeter, {
        Progress = v117,
        Pop = v119
    }), p61)

    v116:GiveTask(function() -- line: 1020
        -- upvalues: v121 (copy), src2 (copy)
        return src2.unmount(v121)
    end)

    local WEB_ESCAPE_PRESSES = Halloween2024BossConfigs.WEB_ESCAPE_PRESSES
    local n6 = 0

    v116:GiveTask(UserInputService.InputBegan:Connect(function(p62) -- line: 1026
        -- upvalues: v118 (copy), v120 (copy), WEB_ESCAPE_PRESSES (copy), n6 (ref), AudioManager (copy), default3 (copy), GameSound (copy)
        if (p62.KeyCode == Enum.KeyCode.Space or p62.KeyCode == Enum.KeyCode.ButtonA or p62.UserInputType == Enum.UserInputType.Touch) and not (n6 >= WEB_ESCAPE_PRESSES) then
            n6 += 1
            v118(n6 / WEB_ESCAPE_PRESSES)
            v120(1.08)
            task.delay(0.06, function() -- line: 1034
                -- upvalues: v120 (copy)
                return v120(1)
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

    return v116
end

function self.handleWebRelease(p63, p64) -- line: 1046
    local UserId = p64.player.UserId
    local stunnedPlayersMaid = p63.stunnedPlayersMaid

    if stunnedPlayersMaid ~= nil then
        local v122 = stunnedPlayersMaid[UserId]

        if v122 ~= nil then
            v122:DoCleaning()
        end
    end

    local stunnedPlayersMaid2 = p63.stunnedPlayersMaid

    if stunnedPlayersMaid2 ~= nil then
        stunnedPlayersMaid2[UserId] = nil
    end
end

function self.handleWebShoot(p65, p66) -- line: 1060
    -- upvalues: AudioManager (copy), OutQuint (copy), Players (copy), default2 (copy), GameSound (copy)
    local v123 = p65:getBossModel()

    if not v123 then
        return nil
    end

    local Pivot = v123:GetPivot()

    AudioManager:playAudio(GameSound.SPIDER_WEB_BRIDGE_IMPACT, {
        rollOffMaxDistance = 400,
        volumeMultiplier = 2,
        position = v123:GetPivot().Position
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
            -- upvalues: v123 (copy)
            v123:PivotTo(p67)
        end, v123:GetPivot(), CFrame.new(v123:GetPivot().Position, PlayerByUserId.Position))
    end

    task.delay(1, function() -- line: 1088
        -- upvalues: v123 (copy), Pivot (copy), OutQuint (copy), default2 (copy)
        default2(0.5, OutQuint, function(p68) -- line: 1089
            -- upvalues: v123 (copy)
            v123:PivotTo(p68)
        end, v123:GetPivot(), Pivot)
    end)
end

function self.handleLegSpike(p69, p70) -- line: 1094
    -- upvalues: AudioManager (copy), KnitClient (copy), Promise (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    if not p69:getBossModel() then
        return nil
    end

    local function v124(p71) -- line: 1099
        -- upvalues: p70 (copy), AudioManager (copy), KnitClient (copy), Promise (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local v125 = p71
        local clone = ReplicatedStorage.Assets.Misc.SpiderQueenSpike:Clone()

        clone.Size *= 0.75

        local v126 = Vector3.FromNormalId(Enum.NormalId.Top) * (clone.Size.Y / 2 - 1)
        local v127 = Vector3.FromNormalId(Enum.NormalId.Bottom) * (clone.Size.Y / 2)
        local v128 = CFrame.new(p71.Position) * CFrame.Angles(0, 0, 3.141592653589793)

        v125 = v128
        clone.Anchored = true
        clone:PivotTo(v128 + v127)
        clone.Parent = Workspace

        local clone2 = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

        clone2:PivotTo(v128)
        clone2.Parent = Workspace

        local v129 = EffectUtil:enableInstanceEffect(clone2)

        AudioManager:playAudio(GameSound.FALLING_ROCKS, {
            volumeMultiplier = 2,
            rollOffMaxDistance = 150,
            position = v128.Position
        })
        task.wait(p70.spikeDelaySec)
        v129:DoCleaning()
        task.delay(2, function() -- line: 1126
            -- upvalues: clone2 (copy)
            return clone2:Destroy()
        end)
        Promise.defer(function() -- line: 1129
            -- upvalues: v125 (ref), clone (copy), v126 (copy), v127 (copy), AudioManager (copy), KnitClient (copy), TweenService (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.SPIKE_ERUPT, {
                volumeMultiplier = 2,
                rollOffMaxDistance = 150,
                position = v125.Position
            })
            KnitClient.Controllers.ScreenShakeController:shake(v125.Position, v125.Position, {
                magnitude = 2.5
            })

            local v130 = TweenService:Create(clone, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {
                CFrame = v125 + v126
            })

            v130:Play()
            v130.Completed:Wait()
            task.wait(0.7)

            local v131 = TweenService:Create(clone, TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {
                CFrame = v125 + v127
            })

            v131:Play()
            v131.Completed:Wait()
            clone:Destroy()
        end)
    end

    for v132, v133 in p70.spawns do
        local _ = v132 - 1

        v124(v133)
    end
end

function self.handleRelocation(p72, p73) -- line: 1160
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Maid (copy), make (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy)
    local v134 = p72:getBossModel()

    if not v134 then
        return nil
    end

    local Humanoid = v134:FindFirstChildWhichIsA("Humanoid")
    local v135 = if Humanoid == nil then Humanoid else Humanoid:FindFirstChildWhichIsA("Animator")

    if not (Humanoid and v135) or not v134.PrimaryPart then
        return nil
    end

    GameAnimationUtil:playAnimation(v135, AnimationType.SPIDER_QUEEN_WEB_CAST_SKY, {
        looped = false
    })

    local v136 = Maid.new()
    local t11 = {}
    local Descendants = v134:GetDescendants()

    local function v137(p74) -- line: 1184
        -- upvalues: t11 (copy), TweenService (copy), Halloween2024BossConfigs (copy)
        if not p74:IsA("BasePart") then
            return
        end

        t11[p74] = p74.Transparency
        TweenService:Create(p74, TweenInfo.new(Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION), {
            Transparency = 1
        }):Play()
    end

    for v138, v139 in Descendants do
        v137(v139, v138 - 1, Descendants)
    end

    p72:castWebUp(v134)

    local RELOCATE_STOMP_DAMAGE_RADIUS = Halloween2024BossConfigs.RELOCATE_STOMP_DAMAGE_RADIUS
    local position = p73.position
    local v142 = make("Part", {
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

    v136:GiveTask(v142)

    local clone = v142:Clone()

    clone.Material = Enum.Material.Neon
    clone.Size = Vector3.new(0.6, 0, 0)
    clone.Transparency = 0.6
    clone.Parent = Workspace
    v136:GiveTask(clone)
    TweenService:Create(clone, TweenInfo.new(Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION + Halloween2024BossConfigs.RELOCATE_STOMP_DELAY), {
        Size = v142.Size
    }):Play()
    task.delay(Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION + Halloween2024BossConfigs.RELOCATE_STOMP_DELAY - 1, function() -- line: 1230
        -- upvalues: v134 (copy), v135 (copy), v136 (copy), t11 (copy), v142 (copy), clone (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy)
        local function v143(p75, p76) -- line: 1231
            -- upvalues: TweenService (copy), Halloween2024BossConfigs (copy)
            TweenService:Create(p76, TweenInfo.new(Halloween2024BossConfigs.RELOCATE_STOMP_DELAY, Enum.EasingStyle.Exponential), {
                Transparency = p75
            }):Play()
        end

        for v144, v145 in t11 do
            v143(v145, v144, t11)
        end

        GameAnimationUtil:playAnimation(v135, AnimationType.SPIDER_QUEEN_LANDING, {
            looped = false
        })
        task.delay(Halloween2024BossConfigs.RELOCATE_STOMP_DELAY, function() -- line: 1243
            -- upvalues: v142 (copy), clone (copy), TweenService (copy)
            TweenService:Create(clone, TweenInfo.new(1, Enum.EasingStyle.Exponential), {
                Transparency = 1
            }):Play()
            TweenService:Create(v142, TweenInfo.new(1, Enum.EasingStyle.Exponential), {
                Transparency = 1
            }):Play()
        end)
        task.delay(1, function() -- line: 1251
            -- upvalues: v134 (copy), v136 (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            local Position = v134:GetPivot().Position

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
            local v147 = Vector3.new(0, select(2, v134:GetBoundingBox()).Y / 2, 0)

            clone:PivotTo(CFrame.new(Position - v147))
            clone.Parent = Workspace
            EffectUtil:playEffects(clone:GetChildren(), nil, {
                destroyAfterSec = 1,
                sizeMultiplier = 3
            })
            task.delay(1, function() -- line: 1273
                -- upvalues: clone (copy)
                return clone:Destroy()
            end)
            v136:DoCleaning()
        end)
    end)
end

function self.handleSlice(p77, p78) -- line: 1280
    -- upvalues: default (copy), AudioManager (copy), OutCubic (copy), OutQuint (copy), make (copy), Players (copy), ReplicatedStorage (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), default3 (copy), Halloween2024BossConfigs (copy), GameSound (copy), WeldUtil (copy)
    local v148 = p77:getBossModel()

    if not v148 then
        return nil
    end

    local Pivot = v148:GetPivot()
    local PlayerByUserId = Players:GetPlayerByUserId(p78.targetUserId)

    if PlayerByUserId ~= nil then
        PlayerByUserId = PlayerByUserId.Character

        if PlayerByUserId ~= nil then
            PlayerByUserId = PlayerByUserId:GetPivot()
        end
    end

    if PlayerByUserId then
        default2(0.5, OutQuint, function(p79) -- line: 1297
            -- upvalues: v148 (copy)
            v148:PivotTo(p79)
        end, v148:GetPivot(), CFrame.new(v148:GetPivot().Position, PlayerByUserId.Position))
    end

    local Position = v148:GetPivot().Position

    AudioManager:playAudio(GameSound.SPIDER_ATTACK_1, {
        rollOffMaxDistance = 300,
        volumeMultiplier = 1.5,
        position = Position
    })
    task.delay(Halloween2024BossConfigs.SLICE_WINDUP, function() -- line: 1308
        -- upvalues: v148 (copy), Pivot (copy), default (copy), AudioManager (copy), OutCubic (copy), OutQuint (copy), make (copy), Players (copy), ReplicatedStorage (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), default3 (copy), GameSound (copy), WeldUtil (copy)
        local clone = ReplicatedStorage.Assets.Misc.SpiderQueenSlice:Clone()

        clone.Handle.Size = clone.Handle.Size * 5.5

        local Humanoid = v148:FindFirstChild("Humanoid")

        if Humanoid then
            Humanoid:AddAccessory(clone)
        end

        WeldUtil:weldCharacterAccessories(v148)

        local Size = clone.Handle.Size
        local v149 = if Size.X >= Size.Y and Size.X >= Size.Z then Vector3.new(Size.X / 2, 0, 0) elseif Size.Y >= Size.Z then Vector3.new(0, Size.Y / 2, 0) else Vector3.new(0, 0, Size.Z / 2)

        make("Trail", {
            Lifetime = 0.15,
            LightEmission = 0,
            FaceCamera = true,
            Attachment0 = make("Attachment", {
                Position = v149,
                Parent = clone.Handle
            }),
            Attachment1 = make("Attachment", {
                Position = v149 * -1,
                Parent = clone.Handle
            }),
            Color = ColorSequence.new(Color3.fromRGB(255, 255, 255)),
            Transparency = NumberSequence.new(0.7, 1),
            Parent = clone.Handle
        })
        default2(0.6, OutCubic, function(p80) -- line: 1336
            -- upvalues: clone (copy)
            for v153, descendant in (clone:GetDescendants()) do
                local _ = v153 - 1

                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant.Transparency = p80
                end
            end
        end, 1, 0)

        local v154 = v148:WaitForChild("Humanoid", 5)

        if not v154 then
            default.Warn("Halloween2024Stage3SceneController: \"Humanoid\" did not appear under " .. v148:GetFullName())

            return nil
        end

        local v155 = v154:WaitForChild("Animator", 5)

        if v155 then
            local v156 = GameAnimationUtil:playAnimation(v155, AnimationType.SPIDER_BOSS_SPIN, {
                speed = 0.7
            })
            local SCYTHE_SPIN_1 = GameSound.SCYTHE_SPIN_1
            local BasePart = v148:FindFirstChildWhichIsA("BasePart")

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

            local v157 = false
            local connection = clone.Handle.Touched:Connect(function(p81) -- line: 1377
                -- upvalues: v157 (ref), Players (copy), default3 (copy)
                if not (Players.LocalPlayer.Character and p81:IsDescendantOf(Players.LocalPlayer.Character)) then
                    return
                end

                if v157 then
                    return nil
                end

                v157 = true
                default3.Client:Get("HitSpiderSword"):SendToServer()
            end)
            local v158

            if v156 ~= nil then
                v156 = v156.Stopped:Once(function() -- line: 1390
                    -- upvalues: clone (copy), connection (copy), v158 (ref), v148 (copy), Pivot (copy), OutCubic (copy), OutQuint (copy), default2 (copy)
                    connection:Disconnect()

                    local v159 = v158

                    if v159 ~= nil then
                        v159:Disconnect()
                    end

                    default2(0.6, OutCubic, function(p82) -- line: 1397
                        -- upvalues: clone (copy)
                        for v160, descendant in (clone:GetDescendants()) do
                            local _ = v160 - 1

                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                descendant.Transparency = p82
                            end
                        end
                    end, 0, 1)
                    default2(0.5, OutQuint, function(p83) -- line: 1411
                        -- upvalues: v148 (copy)
                        v148:PivotTo(p83)
                    end, v148:GetPivot(), Pivot)
                    task.delay(0.8, function() -- line: 1414
                        -- upvalues: clone (copy)
                        clone:Destroy()
                    end)
                end)
            end

            v158 = v156

            return
        end

        default.Warn("Halloween2024Stage3SceneController: \"Animator\" did not appear under " .. v154:GetFullName())

        return nil
    end)
end

function self.fadeOutBoss(p84) -- line: 1422
    -- upvalues: TweenService (copy), Halloween2024BossConfigs (copy)
    local v161 = p84:getBossModel()

    if not v161 then
        return nil
    end

    local t14 = {}
    local Descendants = v161:GetDescendants()

    local function v162(p85) -- line: 1429
        -- upvalues: t14 (copy), TweenService (copy), Halloween2024BossConfigs (copy)
        if not p85:IsA("BasePart") then
            return
        end

        t14[p85] = p85.Transparency
        TweenService:Create(p85, TweenInfo.new(Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION), {
            Transparency = 1
        }):Play()
    end

    for v163, v164 in Descendants do
        v162(v164, v163 - 1, Descendants)
    end

    return function() -- line: 1443
        -- upvalues: t14 (copy), TweenService (copy), Halloween2024BossConfigs (copy)
        local function v165(p86, p87) -- line: 1444
            -- upvalues: TweenService (copy), Halloween2024BossConfigs (copy)
            TweenService:Create(p87, TweenInfo.new(Halloween2024BossConfigs.RELOCATE_STOMP_DELAY, Enum.EasingStyle.Exponential), {
                Transparency = p86
            }):Play()
        end

        for v166, v167 in t14 do
            v165(v167, v166, t14)
        end
    end
end

function self.handleVoidGame(p88, p89) -- line: 1455
    -- upvalues: Flamework (copy), default (copy), AnnouncementVariant (copy), AudioManager (copy), KnitClient2 (copy), PingType (copy), make (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsImageId (copy), Halloween2024BossConfigs (copy), GameSound (copy), b44cff (copy), fillCaveWithDust (copy)
    local v168 = p88:getBossModel()

    if v168 then
        local v169 = v168:WaitForChild("Humanoid", 5)

        if v169 then
            local v170 = v169:WaitForChild("Animator", 5)

            if v170 then
                local v171 = p88:fadeOutBoss()

                GameAnimationUtil:playAnimation(v170, AnimationType.SPIDER_QUEEN_WEB_CAST_SKY, {
                    looped = false
                })
                p88:castWebUp(v168)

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

                for _, v172 in p89.gapRocks do
                    local v173 = make("Highlight", {
                        FillTransparency = 0.75,
                        OutlineTransparency = 0.2,
                        FillColor = b44cff,
                        OutlineColor = Color3.fromRGB(255, 255, 255),
                        DepthMode = Enum.HighlightDepthMode.Occluded,
                        Parent = v172
                    })

                    task.delay(p89.gameEndTime - Workspace:GetServerTimeNow(), function() -- line: 1528
                        -- upvalues: v173 (copy)
                        return v173:Destroy()
                    end)

                    local v174 = Flamework.resolveDependency("client/controllers/game/ping/ping-controller@PingController"):createIndicator(v172.Position, PingType.ATTACK, nil, {
                        hidePlayerIcon = true,
                        indicatorLifetime = p89.gameEndTime - Workspace:GetServerTimeNow(),
                        image = BedwarsImageId.BOW_ARROW_ICON_SOLID
                    })

                    v173.Destroying:Connect(function() -- line: 1537
                        -- upvalues: v174 (copy)
                        return v174:destroy()
                    end)
                end

                local v175 = Halloween2024BossConfigs.FOG_RAISE_DURATION + Halloween2024BossConfigs.FOG_RAISED_HOLD_DURATION + Halloween2024BossConfigs.FOG_LOWER_DURATION

                task.delay(p89.gameEndTime - v175 - Workspace:GetServerTimeNow(), function() -- line: 1543
                    -- upvalues: p89 (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
                    local v176 = AudioManager:playAudio(GameSound.GHOST_PILLAR_LOOP, {
                        volumeMultiplier = 2,
                        looped = true
                    })

                    task.delay(p89.gameEndTime - Workspace:GetServerTimeNow(), function() -- line: 1548
                        -- upvalues: v176 (copy)
                        local v177 = v176

                        if v176 ~= nil then
                            v177 = v176:Destroy()
                        end

                        return v177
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
                    -- upvalues: p88 (copy), v168 (copy), v170 (copy), v171 (copy), landingCFrame (copy)
                    return p88:dropFromCeiling(v168, v170, landingCFrame, v171)
                end)

                return
            end

            default.Warn("Halloween2024Stage3SceneController: \"Animator\" did not appear under " .. v169:GetFullName())
        else
            default.Warn("Halloween2024Stage3SceneController: \"Humanoid\" did not appear under " .. v168:GetFullName())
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

    local v178 = make("Part", t15)
    local v179 = make("Attachment", {
        Parent = p92
    })

    v178.Destroying:Once(function() -- line: 1588
        -- upvalues: v179 (copy)
        return v179:Destroy()
    end)
    make("Beam", {
        LightEmission = 0.4,
        Width0 = 1,
        Width1 = 1,
        FaceCamera = true,
        Attachment0 = make("Attachment", {
            Parent = v178
        }),
        Attachment1 = v179,
        Color = ColorSequence.new(Color3.fromRGB(235, 235, 235)),
        Transparency = NumberSequence.new(0.1),
        Parent = v178
    })

    return v178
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

    local v180 = GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_IDLE_AGGRO, {
        looped = false
    })
    local CFrame = PrimaryPart.CFrame
    local v181 = CFrame + Vector3.new(0, Halloween2024BossConfigs.ROAR_LIFT, 0)
    local v182 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

    TweenService:Create(PrimaryPart, v182, {
        CFrame = v181
    }):Play()
    task.delay(Halloween2024BossConfigs.PHASE_TRANSITION_DURATION, function() -- line: 1629
        -- upvalues: PrimaryPart (copy), v180 (copy), CFrame (copy), v181 (copy), v182 (copy), TweenService (copy)
        if v180 ~= nil then
            v180:Stop(0.2)
        end

        if not PrimaryPart.Parent or (PrimaryPart.Position - v181.Position).Magnitude > 0.5 then
            return nil
        end

        TweenService:Create(PrimaryPart, v182, {
            CFrame = CFrame
        }):Play()
    end)
end

function self.handleBroodFrenzy(p96) -- line: 1648
    -- upvalues: make (copy), TweenService (copy), ff3b3b (copy)
    local v183 = p96:getBossModel()

    if not v183 then
        return nil
    end

    p96:playRoar(v183)

    local v184 = make("Highlight", {
        FillTransparency = 0.8,
        OutlineTransparency = 0.3,
        FillColor = ff3b3b,
        OutlineColor = ff3b3b,
        DepthMode = Enum.HighlightDepthMode.Occluded,
        Parent = v183
    })

    TweenService:Create(v184, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        OutlineTransparency = 0.8
    }):Play()
    p96.sceneMaid:GiveTask(v184)
end

function self.handleVenomSpit(p97, p98) -- line: 1667
    -- upvalues: AudioManager (copy), Linear (copy), make (copy), Workspace (copy), default2 (copy), Halloween2024BossConfigs (copy), GameSound (copy), v3 (copy), makeFloorDisc (copy)
    local v185 = p97:getBossModel()

    if not v185 then
        return nil
    end

    local VenomPools = Halloween2024BossConfigs.VenomPools
    local v186 = v185:GetPivot().Position + Vector3.new(0, 6, 0)

    AudioManager:playAudio(GameSound.GOO_SPIT, {
        rollOffMinDistance = 40,
        rollOffMaxDistance = 300,
        volumeMultiplier = 2.5,
        position = v186
    })

    for _, v187 in p98.targets do
        local v188 = makeFloorDisc(v187, VenomPools.RADIUS, v3, Enum.Material.ForceField)

        task.delay(VenomPools.FLIGHT_TIME, function() -- line: 1684
            -- upvalues: v188 (copy)
            return v188:Destroy()
        end)

        local v189 = make("Part", {
            Size = Vector3.new(2.5, 2.5, 2.5),
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Shape = Enum.PartType.Ball,
            Material = Enum.Material.Neon,
            Color = v3,
            Position = v186,
            Parent = Workspace
        })

        default2(VenomPools.FLIGHT_TIME, Linear, function(p99) -- line: 1701
            -- upvalues: v186 (copy), v187 (copy), v189 (copy)
            v189.Position = v186:Lerp(v187, p99) + Vector3.new(0, math.sin(p99 * 3.141592653589793) * 25, 0)
        end)
        task.delay(VenomPools.FLIGHT_TIME, function() -- line: 1706
            -- upvalues: v189 (copy)
            return v189:Destroy()
        end)
    end
end

function self.watchVenomPools(p100) -- line: 1711
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy), v3 (copy), makeFloorDisc (copy)
    p100.sceneMaid:GiveTask(WatchCollectionTag("ArachneVenomPool", function(p101) -- line: 1712
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy), v3 (copy), makeFloorDisc (copy)
        local VenomPools = Halloween2024BossConfigs.VenomPools
        local Position = p101.Position
        local v194 = makeFloorDisc(Position - Vector3.new(0, 0.2, 0), VenomPools.RADIUS, v3, Enum.Material.Neon)

        v194.Size = Vector3.new(0.3, 0, 0)
        v194.Transparency = 0.45
        TweenService:Create(v194, TweenInfo.new(0.25, Enum.EasingStyle.Back), {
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
            -- upvalues: v194 (copy), clone (copy), TweenService (copy)
            clone:Destroy()
            TweenService:Create(v194, TweenInfo.new(0.5), {
                Transparency = 1
            }):Play()
            task.delay(0.5, function() -- line: 1746
                -- upvalues: v194 (copy)
                return v194:Destroy()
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

        local v198 = Maid.new()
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
        v198:GiveTask(clone)

        local v199 = make("Highlight", {
            FillTransparency = 0.6,
            OutlineTransparency = 0,
            FillColor = b44cff,
            OutlineColor = Color3.fromRGB(255, 255, 255),
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
            Parent = clone
        })
        local v200 = make("BillboardGui", {
            StudsOffset = Vector3.new(0, 4.5, 0),
            AlwaysOnTop = true,
            Size = UDim2.fromOffset(80, 60),
            Parent = clone
        })
        local v201 = make("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 40,
            TextStrokeTransparency = 0,
            Size = UDim2.fromScale(1, 1),
            Font = Enum.Font.GothamBlack,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromHex("2a0f3d"),
            Parent = v200
        })

        v198:GiveTask(RunService.RenderStepped:Connect(function() -- line: 1803
            -- upvalues: Attribute (copy), v199 (copy), v201 (copy), Workspace (copy), ff3b3b (copy)
            local v203 = math.max(Attribute - Workspace:GetServerTimeNow(), 0)

            v201.Text = tostring((math.ceil(v203)))
            v201.TextColor3 = if v203 <= 3 then ff3b3b else Color3.fromRGB(255, 255, 255)

            local v206 = if v203 <= 3 then 14 else 5

            v199.FillTransparency = math.sin(os.clock() * v206) * 0.25 + 0.45
        end))
        p103.Destroying:Once(function() -- line: 1811
            -- upvalues: p103 (copy), v198 (copy), Position (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            local v208 = p103:GetAttribute("Hatched") == true

            v198:DoCleaning()

            if v208 then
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
            local v211 = Vector3.new(math.random() - 0.5, 0, math.random() - 0.5).Unit * 0.6

            TweenService:Create(rock, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 2, true), {
                CFrame = rock.CFrame + v211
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
    local v213 = Stalactites.RUMBLE_TIME + (if #delays > 0 then math.max(unpack(delays)) else 0) + Stalactites.FALL_TIME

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
        cycles = math.ceil(v213 * 8),
        duration = v213
    })
    task.spawn(function() -- line: 1909
        -- upvalues: positions (copy), v213 (copy), Workspace (copy), puffDust (copy), dropCeilingDebris (copy)
        local v215 = Random.new()
        local v216 = os.clock() + v213

        while os.clock() < v216 do
            for _ = 1, math.min(3, #positions) do
                local v218 = positions[v215:NextInteger(0, #positions - 1) + 1]

                dropCeilingDebris(v218 + Vector3.new(v215:NextNumber(-4, 4), 0, v215:NextNumber(-4, 4)))
                puffDust(v218)
            end

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.Focus.Position
            end

            if CurrentCamera then
                dropCeilingDebris(CurrentCamera + Vector3.new(v215:NextNumber(-30, 30), 0, v215:NextNumber(-30, 30)))
            end

            task.wait(0.4)
        end
    end)

    local function v223(p108, p109) -- line: 1931
        -- upvalues: Stalactites (copy), positions (copy), delays (copy), TweenService (copy), v4 (copy), makeFloorDisc (copy), crashStalactite (copy)
        local RUMBLE_TIME = Stalactites.RUMBLE_TIME
        local v224 = delays[p109 + 1]

        if v224 == nil then
            v224 = 0
        end

        local v225 = RUMBLE_TIME + v224 + Stalactites.FALL_TIME
        local v226 = Stalactites.RUMBLE_TIME + Stalactites.FALL_TIME

        task.delay(v225 - v226, function() -- line: 1940
            -- upvalues: p108 (copy), v226 (copy), Stalactites (copy), TweenService (copy), v4 (copy), makeFloorDisc (copy)
            local v227 = makeFloorDisc(p108, Stalactites.CRUSH_RADIUS, v4, Enum.Material.Neon)

            v227.Transparency = 1
            TweenService:Create(v227, TweenInfo.new(v226), {
                Transparency = 0.3
            }):Play()
            task.delay(v226, function() -- line: 1946
                -- upvalues: v227 (copy)
                return v227:Destroy()
            end)
        end)
        task.delay(v225, function() -- line: 1951
            -- upvalues: p108 (copy), positions (copy), crashStalactite (copy)
            return crashStalactite(p108, if #positions > 7 then 1.2 else 2.5)
        end)
    end

    for v229, v230 in positions do
        v223(v230, v229 - 1, positions)
    end
end

function self.handleWebStorm(p110, p111) -- line: 1959
    -- upvalues: Flamework (copy), AnnouncementVariant (copy), AudioManager (copy), Maid (copy), make (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy), GameSound (copy), b44cff (copy), playWebCone (copy)
    local v231 = p110:getBossModel()
    local Humanoid

    if v231 ~= nil then
        Humanoid = v231:FindFirstChildWhichIsA("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid:FindFirstChildWhichIsA("Animator")
        end
    else
        Humanoid = v231
    end

    if not (v231 and Humanoid) then
        return nil
    end

    local webStormMaid = p110.webStormMaid

    if webStormMaid ~= nil then
        webStormMaid:DoCleaning()
    end

    local v232 = Maid.new()

    p110.webStormMaid = v232

    local WebStorm = Halloween2024BossConfigs.WebStorm
    local landingCFrame, endTime = p111.landingCFrame, p111.endTime
    local v233 = p110:fadeOutBoss()

    GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_WEB_CAST_SKY, {
        looped = false
    })
    p110:castWebUp(v231)

    for _, v234 in p111.sprays do
        task.delay(v234.fireTime - WebStorm.HINT_TIME - Workspace:GetServerTimeNow(), function() -- line: 1990
            -- upvalues: p110 (copy), v232 (copy), v234 (copy), AudioManager (copy), GameSound (copy)
            if p110.webStormMaid ~= v232 then
                return nil
            end

            AudioManager:playAudio(GameSound.SPIDER_QUEEN_BOSS_SHRIEK, {
                rollOffMaxDistance = 400,
                playbackSpeedMultiplier = 0.55,
                volumeMultiplier = 0.6,
                fadeInTime = 0.3,
                position = v234.origin
            })
        end)
        task.delay(v234.fireTime - WebStorm.WINDUP - Workspace:GetServerTimeNow(), function() -- line: 2003
            -- upvalues: p110 (copy), v232 (copy), WebStorm (copy), v234 (copy), AudioManager (copy), make (copy), Workspace (copy), GameSound (copy), playWebCone (copy)
            if p110.webStormMaid ~= v232 then
                return nil
            end

            AudioManager:playAudio(GameSound.SPIDER_WEB_BRIDGE_FIRE, {
                rollOffMaxDistance = 400,
                volumeMultiplier = 2,
                position = v234.origin
            })

            local t18 = {
                Name = "WebStormSprayOrigin",
                Size = Vector3.new(1, 1, 1)
            }

            t18.Position = v234.origin + Vector3.new(0, 3, 0)
            t18.Transparency = 1
            t18.Anchored = true
            t18.CanCollide = false
            t18.CanQuery = false
            t18.CanTouch = false
            t18.Parent = Workspace

            local v235 = make("Part", t18)

            v232:GiveTask(v235)
            task.delay(WebStorm.WINDUP + 1, function() -- line: 2029
                -- upvalues: v235 (copy)
                return v235:Destroy()
            end)
            playWebCone(v234.origin, make("Attachment", {
                Parent = v235
            }), v234.direction, WebStorm.CONE_ANGLE / 2, v234.range, WebStorm.WINDUP)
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
        -- upvalues: p110 (copy), v231 (copy), Humanoid (ref), v232 (copy), landingCFrame (copy), v233 (copy)
        if p110.webStormMaid ~= v232 then
            return nil
        end

        v232:DoCleaning()
        p110.webStormMaid = nil
        p110:dropFromCeiling(v231, Humanoid, landingCFrame, v233)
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
    local v236 = p117:getBossModel()

    if not v236 then
        return nil
    end

    local CeilingHang = Halloween2024BossConfigs.CeilingHang
    local Humanoid = v236:FindFirstChildWhichIsA("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChildWhichIsA("Animator")
    end

    local Position = v236:GetPivot().Position

    if p118.state == "rise" then
        local ceilingHangMaid = p117.ceilingHangMaid

        if ceilingHangMaid ~= nil then
            ceilingHangMaid:DoCleaning()
        end

        local v237 = Maid.new()

        p117.ceilingHangMaid = v237

        if Humanoid then
            GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_WEB_CAST_SKY, {
                looped = false
            })
        end

        AudioManager:playAudio(GameSound.SPIDER_WEB_BLOCK_CREATED, {
            rollOffMaxDistance = 300,
            position = v236:GetPivot().Position
        })

        local PrimaryPart = v236.PrimaryPart

        if PrimaryPart then
            v237:GiveTask(p117:attachHangThread(PrimaryPart, PrimaryPart.Position))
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
            local v238 = ceilingHangMaid

            if ceilingHangMaid ~= nil then
                v238 = ceilingHangMaid:DoCleaning()
            end

            return v238
        end)

        return nil
    end

    local v239 = p118.targets or {}

    if p118.state == "venomRain" then
        for v240, v241 in v239 do
            local v242 = v240 - 1

            task.delay(v242 * CeilingHang.VENOM_TIER_INTERVAL, function() -- line: 2140
                -- upvalues: CeilingHang (copy), Position (copy), v241 (copy), AudioManager (copy), Linear (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), GameSound (copy), EffectUtil (copy), v3 (copy), makeFloorDisc (copy)
                local v243 = makeFloorDisc(v241, CeilingHang.VENOM_RADIUS, v3, Enum.Material.ForceField)

                AudioManager:playAudio(GameSound.GOO_SPIT, {
                    rollOffMinDistance = 40,
                    rollOffMaxDistance = 300,
                    volumeMultiplier = 1,
                    position = Position
                })

                local v244 = make("Part", {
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
                    -- upvalues: v244 (copy), Position (copy), v241 (copy)
                    v244.Position = Position:Lerp(v241, p119)
                end)
                task.delay(CeilingHang.VENOM_FLIGHT_TIME, function() -- line: 2165
                    -- upvalues: v243 (copy), v244 (copy), v241 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                    v244:Destroy()
                    v243:Destroy()

                    local clone = ReplicatedStorage.Assets.Effects.TrapperVenomBurst:Clone()

                    clone.Position = v241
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
                        position = v241
                    })
                end)
            end)
        end

        return nil
    end

    if #v239 == 0 then
        return nil
    end

    AudioManager:playAudio(GameSound.SPIDER_ATTACK_1, {
        rollOffMaxDistance = 300,
        position = Position
    })

    for _, v245 in v239 do
        local v246 = makeFloorDisc(v245, CeilingHang.BARRAGE_MARK_RADIUS, v4, Enum.Material.ForceField)

        task.delay(CeilingHang.BARRAGE_WINDUP + 0.3, function() -- line: 2198
            -- upvalues: v246 (copy)
            return v246:Destroy()
        end)
    end
end

function self.handleCeilingAmbush(p120, p121) -- line: 2203
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Maid (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), Halloween2024BossConfigs (copy), GameSound (copy), EffectUtil (copy), b44cff (copy), v4 (copy), makeFloorDisc (copy)
    local v247 = p120:getBossModel()

    if not v247 then
        return nil
    end

    local CeilingAmbush = Halloween2024BossConfigs.CeilingAmbush
    local Humanoid = v247:FindFirstChildWhichIsA("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChildWhichIsA("Animator")
    end

    if p121.state == "climb" then
        local ceilingAmbushMaid = p120.ceilingAmbushMaid

        if ceilingAmbushMaid ~= nil then
            ceilingAmbushMaid:DoCleaning()
        end

        local v248 = Maid.new()

        p120.ceilingAmbushMaid = v248

        if Humanoid then
            GameAnimationUtil:playAnimation(Humanoid, AnimationType.SPIDER_QUEEN_WEB_CAST_SKY, {
                looped = false
            })
        end

        p120:castWebUp(v247)

        local v249 = p120:fadeOutBoss()

        if v249 then
            v248:GiveTask(v249)
        end

        local arenaMin, arenaMax = p121.arenaMin, p121.arenaMax
        local v250 = if p121.targetUserId == nil then nil else Players:GetPlayerByUserId(p121.targetUserId)
        local v251 = makeFloorDisc(Vector3.new(0, 0, 0), CeilingAmbush.RADIUS, Color3.fromRGB(40, 0, 60), Enum.Material.SmoothPlastic)

        v251.Transparency = 0.35
        v251.Name = "ArachneShadow"
        v248:GiveTask(v251)
        make("Highlight", {
            FillTransparency = 1,
            OutlineTransparency = 0,
            OutlineColor = b44cff,
            DepthMode = Enum.HighlightDepthMode.Occluded,
            Parent = v251
        })

        local v252 = AudioManager:playAudio(GameSound.SPIDER_QUEEN_SPIDERLING_RUN_LOOP, {
            looped = true,
            playbackSpeedMultiplier = 0.8,
            parent = v251
        })

        v248:GiveTask(function() -- line: 2254
            -- upvalues: v252 (copy)
            local v253 = v252

            if v252 ~= nil then
                v253 = v252:Stop()
            end

            return v253
        end)
        v248:GiveTask(RunService.RenderStepped:Connect(function() -- line: 2261
            -- upvalues: CeilingAmbush (copy), arenaMin (copy), arenaMax (copy), v251 (copy), v250 (copy)
            local v254 = v250

            if v250 ~= nil then
                v254 = v250.Character
            end

            local v255 = if v254 == nil then v254 else v254:FindFirstChildWhichIsA("Humanoid")

            if not (v254 and v255) then
                return nil
            end

            local v257 = v254:GetPivot().Position - Vector3.new(0, v255.HipHeight + 1, 0)

            if arenaMin and arenaMax then
                v257 = CeilingAmbush.clampToArena(v257, arenaMin, arenaMax)
            end

            v251.CFrame = CFrame.new(v257 + Vector3.new(0, 0.2, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
        end))

        return nil
    end

    local ceilingAmbushMaid = p120.ceilingAmbushMaid
    local position = p121.position

    if not (ceilingAmbushMaid and position) then
        return nil
    end

    ceilingAmbushMaid:DoCleaning()

    local v260 = makeFloorDisc(position, CeilingAmbush.RADIUS, v4, Enum.Material.ForceField)

    TweenService:Create(v260, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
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
        -- upvalues: position (copy), v260 (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        v260:Destroy()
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
    local v261 = Maid.new()

    v261:GiveTask(ClientSyncEvents.SwordSwing:connect(function(p126) -- line: 2403
        p126:setCancelled(true)
    end))
    v261:GiveTask(ClientSyncEvents.StartLaunchProjectile:connect(function(p127) -- line: 2406
        p127:setCancelled(true)
    end))
    v261:GiveTask(ClientSyncEvents.BeginProjectileTargeting:connect(function(p128) -- line: 2409
        p128:setCancelled(true)
    end))
    v261:GiveTask(ClientSyncEvents.StartConsuming:connect(function(p129) -- line: 2412
        p129:setCancelled(true)
    end))

    return v261
end

function self.castWebUp(p130, p131) -- line: 2417
    -- upvalues: AudioManager (copy), make (copy), Workspace (copy), BedwarsImageId (copy), Halloween2024BossConfigs (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.SPIDER_WEB_BLOCK_CREATED, {
        rollOffMinDistance = 150,
        rollOffMaxDistance = 300,
        position = p131:GetPivot().Position
    })

    local v262 = p131:FindFirstChild("RightGripAttachment", true)

    if not v262 then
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

    local v263 = make("Part", t19)

    p130:fadeBeam(make("Beam", {
        FaceCamera = true,
        TextureSpeed = 0.5,
        Parent = v263,
        Attachment0 = make("Attachment", {
            Parent = v263
        }),
        Attachment1 = v262,
        Texture = BedwarsImageId.WEB_FLAT,
        TextureMode = Enum.TextureMode.Stretch,
        Transparency = NumberSequence.new(0)
    }), Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION, "OUT")
    task.delay(Halloween2024BossConfigs.RELOCATE_ASCEND_DURATION, function() -- line: 2454
        -- upvalues: v263 (copy)
        return v263:Destroy()
    end)
end

function self.fadeBeam(_, p133, p134, p135) -- line: 2458
    -- upvalues: Maid (copy), RunService (copy)
    local v264 = Maid.new()
    local n7 = 0

    v264:GiveTask(RunService.Heartbeat:Connect(function(p136) -- line: 2461
        -- upvalues: p133 (copy), p134 (copy), p135 (copy), v264 (copy), n7 (ref)
        n7 += p136

        if n7 >= p134 then
            v264:DoCleaning()

            return nil
        end

        local v265 = if p135 == "IN" then 1 - n7 / p134 else n7 / p134

        p133.Transparency = NumberSequence.new(v265)
    end))
end

function self.getBossModel(_) -- line: 2471
    -- upvalues: CollectionService (copy)
    local SpiderBoss = CollectionService:GetTagged("SpiderBoss")

    return if #SpiderBoss ~= 0 then SpiderBoss[1] else nil
end

function self.handleSlash(p138, _) -- line: 2478
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), WeldUtil (copy)
    local v266 = p138:getBossModel()

    if not v266 then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Misc.LongSpiderQueenSlice:Clone()

    task.delay(5, function() -- line: 2484
        -- upvalues: clone (copy)
        if clone ~= nil then
            clone:Destroy()
        end
    end)

    local Humanoid = v266:FindFirstChild("Humanoid")

    if Humanoid then
        Humanoid:AddAccessory(clone)
    end

    WeldUtil:weldCharacterAccessories(v266)

    local v267 = if Humanoid == nil then Humanoid else Humanoid:FindFirstChildWhichIsA("Animator")

    if not (Humanoid and v267) then
        return nil
    end

    local v268 = GameAnimationUtil:playAnimation(v267, AnimationType.HEAVENLY_SWORD_CHARGE, {
        looped = false
    })
    local v269 = v268

    if not (v268 and (if v268 == nil then v268 else v268.Length) > 0) then
        return
    end

    if v268 ~= nil then
        v268:AdjustSpeed(v268.Length / 3)
    end

    task.wait(2.5)

    local v270 = GameAnimationUtil:playAnimation(v267, AnimationType.SWORD_SWING_1, {
        looped = false
    })

    v269 = v270
    AudioManager:playAudio(GameSound.LIGHT_SWORD_ATTACK, {
        position = nil,
        rollOffMaxDistance = 220
    })

    if v270 ~= nil then
        v270:AdjustSpeed(0.5)
    end

    task.delay(1.35, function() -- line: 2532
        -- upvalues: v267 (copy), v269 (ref), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.INFERNAL_SWORD_ATTACK, {
            position = nil,
            rollOffMaxDistance = 220
        })
        v269 = GameAnimationUtil:playAnimation(v267, AnimationType.SWORD_SWING_2, {
            looped = false
        })

        local v271 = v269

        if v271 ~= nil then
            v271:AdjustSpeed(0.6)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
