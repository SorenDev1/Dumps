-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, ColorUtil, GameQueryUtil, WatchCollectionTag = out.AudioManager, out.ColorUtil, out.GameQueryUtil, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, Linear = v1.InQuad, v1.Linear
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local SoundService, TweenService, Workspace = services.SoundService, services.TweenService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local HalloweenEventEnvironment = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "games", "halloween-event", "ambient", "halloween-event-environment").HalloweenEventEnvironment
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "effect", "vignette", "vignette-meta").VignetteType
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "constants", "skeleton-boss-scene-constants")
local getSkullTossPosition, SkeletonBossAction, SkeletonBossConfigs = v2.getSkullTossPosition, v2.SkeletonBossAction, v2.SkeletonBossConfigs
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local BaseSceneController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "base-scene-controller").BaseSceneController
local v3 = Color3.fromHex("43ff8e")

local function getUprightRotation(p1) -- line: 49
    if p1.X >= p1.Y and p1.X >= p1.Z then
        return CFrame.Angles(0, 0, 1.5707963267948966)
    end

    if p1.Z >= p1.Y then
        return CFrame.Angles(1.5707963267948966, 0, 0)
    end

    return CFrame.new()
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 62
        return "SkeletonBossSceneController"
    end,
    __index = BaseSceneController
})

self.__index = self

function self.new(...) -- line: 68
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p2) -- line: 72
    -- upvalues: Maid (copy), SceneKey (copy), BaseSceneController (copy)
    BaseSceneController.constructor(p2, SceneKey.SKELETON_BOSS)
    p2.Name = "SkeletonBossSceneController"
    p2.sceneMaid = Maid.new()
    p2.sceneLightingModifiers = {}
    p2.musicTracks = {}
    p2.lastHitBoneObstacleTime = -1
    p2.actionStateVariables = {
        reviveStateData = nil,
        randomWalkAnimationMaid = nil
    }
end

function self.KnitStart(p3) -- line: 84
    -- upvalues: BaseSceneController (copy)
    BaseSceneController.KnitStart(p3)
end

function self.onSceneLoadingScreenStart(_) -- line: 87
    -- upvalues: KnitClient2 (copy)
    KnitClient2.Controllers.PreloadController:runPreload({
        animations = {},
        sounds = {}
    })
end

function self.onSceneStart(p5) -- line: 93
    -- upvalues: AudioManager (copy), ColorUtil (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), InQuad (copy), default (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), VignetteType (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), TitleType (copy), MonsterType (copy), default3 (copy), GameSound (copy), EffectUtil (copy)
    p5:setupAudioAmbience()
    p5:setupSceneLighting()
    p5.sceneMaid:GiveTask(WatchCollectionTag("SkeletonBoss", function(p6) -- line: 97
        -- upvalues: p5 (copy), AudioManager (copy), ColorUtil (copy), KnitClient2 (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
        p5:delayForScene(1.5, function() -- line: 98
            -- upvalues: p6 (copy), ColorUtil (copy), KnitClient2 (copy), EntityUtil (copy)
            local v6 = EntityUtil:getEntity(p6)

            if v6 then
                KnitClient2.Controllers.BossBarController:mountEntityBossBar(v6, {
                    DisplayName = "MARROW",
                    Gradient = ColorSequence.new(ColorUtil.hexColor(62207), ColorUtil.hexColor(4456334))
                })
            end
        end)

        local HALLOWEEN_BOSS_SPAWN = GameSound.HALLOWEEN_BOSS_SPAWN
        local BasePart = p6:FindFirstChildWhichIsA("BasePart")

        if BasePart ~= nil then
            BasePart = BasePart.Position
        end

        local t4 = {
            position = BasePart,
            rollOffMaxDistance = 400
        }

        t4.rollOffMinDistance = 60
        AudioManager:playAudio(HALLOWEEN_BOSS_SPAWN, t4)

        local v7 = p6:WaitForChild("Humanoid", 5)

        if not v7 then
            default.Warn("SkeletonBossSceneController: \"Humanoid\" did not appear under " .. p6:GetFullName())

            return nil
        end

        local v8 = v7:WaitForChild("Animator", 5)

        if v8 then
            local v9 = GameAnimationUtil:playAnimation(v8, AnimationType.SKELETON_IDLE, {
                looped = true
            })

            if v9 then
                v9.Priority = Enum.AnimationPriority.Idle
            end

            GameAnimationUtil:playAnimation(v8, AnimationType.WARLOCK_ENTER_SCENE)

            return
        end

        default.Warn("SkeletonBossSceneController: \"Animator\" did not appear under " .. v7:GetFullName())

        return nil
    end))
    p5.sceneMaid:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p7) -- line: 138
        -- upvalues: KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), TitleType (copy), MonsterType (copy)
        if p7.entityInstance:GetAttribute("MonsterType") ~= MonsterType.HALLOWEEN_SKELETON_BOSS then
            return nil
        end

        local Position = p7.entityInstance:GetPivot().Position

        KnitClient.Controllers.RewardController:spawnRewards({
            {
                title = TitleType.SKELETON_SLAYER
            }
        }, {
            location = Position
        })

        local clone = ReplicatedStorage.Assets.Misc.CryptRewards:FindFirstChildWhichIsA("Model"):Clone()

        clone.Parent = Workspace
        clone:PivotTo(CFrame.new(Position))
        clone.PrimaryPart.Velocity = Vector3.new(0, 55, 0)
    end))
    p5.sceneMaid:GiveTask(default3.Client:GetNamespace("Halloween2025Remotes"):Get("SkeletonBossGasCloudCurse"):Connect(function(p8) -- line: 155
        -- upvalues: AudioManager (copy), KnitClient2 (copy), Workspace (copy), VignetteType (copy), GameSound (copy)
        local v10 = p8 - Workspace:GetServerTimeNow()

        if not (v10 > 0) then
            return
        end

        AudioManager:playAudio(GameSound.CURSE_INFLICT)
        KnitClient2.Controllers.VignetteController:createVignette(VignetteType.POISON_SPLASH)
        task.delay(v10, function() -- line: 161
            -- upvalues: KnitClient2 (copy), VignetteType (copy)
            KnitClient2.Controllers.VignetteController:destroyVignette(VignetteType.POISON_SPLASH)
        end)
    end))
    p5.sceneMaid:GiveTask(WatchCollectionTag("SkeletonBossGasCloud", function(p9) -- line: 166
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local v11 = AudioManager:playAudio(GameSound.CURSE_ACTIVATE, {
            rollOffMinDistance = 60,
            rollOffMaxDistance = 100,
            parent = p9
        })
        local clone = ReplicatedStorage.Assets.Effects.Potion.PoisonSplashPotion:Clone()

        clone:PivotTo(p9:GetPivot())
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 3
        })

        local clone2 = ReplicatedStorage.Assets.Effects.SkeletonKit_Smoke:Clone()

        clone2.Smoke.Size = NumberSequence.new(18)
        clone2:PivotTo(CFrame.new(p9:GetPivot().Position))
        clone2.Parent = Workspace
        clone2.Smoke:Emit(10)

        local v12 = AudioManager:playAudio(GameSound.SKELETON_KIT_SMOKE_LOOP, {
            rollOffMinDistance = 50,
            rollOffMaxDistance = 85,
            volumeMultiplier = 2.2,
            looped = true,
            parent = p9
        })
        local Duration = p9:GetAttribute("Duration")

        if Duration ~= nil then
            task.delay(Duration, function() -- line: 195
                -- upvalues: p9 (copy), v11 (copy), clone2 (copy), v12 (copy)
                p9:Destroy()
                clone2:Destroy()
                v11:Destroy()
                v12:Destroy()
            end)
        end
    end))
    p5.sceneMaid:GiveTask(WatchCollectionTag("SkeletonPlatform", function(p10) -- line: 203
        -- upvalues: AudioManager (copy), InQuad (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
        make("Highlight", {
            FillTransparency = 0.5,
            OutlineTransparency = 0,
            Parent = p10,
            OutlineColor = Color3.fromRGB(69, 255, 227),
            FillColor = Color3.fromRGB(69, 255, 227),
            DepthMode = Enum.HighlightDepthMode.Occluded
        })

        local CFrame = p10.CFrame
        local v13 = p10.CFrame + Vector3.new(0, 15, 0)

        default2(0.3, InQuad, function(p11) -- line: 218
            -- upvalues: p10 (copy), CFrame (copy), v13 (copy)
            p10.CFrame = v13:Lerp(CFrame, p11)
        end)
        default2(0.3, InQuad, function(p12) -- line: 222
            -- upvalues: p10 (copy)
            p10.Transparency = p12
        end, 1, 0)
        AudioManager:playAudio(GameSound.ENDURANCE_ROCK_HIT_1, {
            rollOffMaxDistance = 330,
            rollOffMinDistance = 125,
            volumeMultiplier = 1.3,
            position = p10.Position
        })
        task.delay(9.75, function() -- line: 233
            -- upvalues: p10 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            local clone = ReplicatedStorage.Assets.Effects.HalloweenExplosion:Clone()

            clone.Position = p10.Position
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 3,
                sizeMultiplier = 2
            })
            AudioManager:playAudio(GameSound.ENDURANCE_ROCK_HIT_3, {
                rollOffMaxDistance = 330,
                rollOffMinDistance = 125,
                volumeMultiplier = 1.3,
                position = p10.Position
            })
        end)
    end))
    p5.sceneMaid:GiveTask(default3.Client:GetNamespace("Halloween2025Remotes"):Get("SkeletonBossAction"):Connect(function(p13) -- line: 249
        -- upvalues: p5 (copy)
        p5:routeBossAction(p13.action, p13.actionData)
    end))
end

function self.onSceneShutdown(p14) -- line: 255
    -- upvalues: KnitClient2 (copy), VignetteType (copy)
    p14.sceneMaid:DoCleaning()
    p14:disableMusic()

    local randomWalkAnimationMaid = p14.actionStateVariables.randomWalkAnimationMaid

    if randomWalkAnimationMaid ~= nil then
        randomWalkAnimationMaid:DoCleaning()
    end

    p14.actionStateVariables.randomWalkAnimationMaid = nil

    local skullToss = p14.skullToss

    if skullToss ~= nil then
        skullToss.maid:DoCleaning()
    end

    p14.skullToss = nil
    KnitClient2.Controllers.VignetteController:destroyVignette(VignetteType.POISON_SPLASH)
end

function self.disableMusic(p15) -- line: 270
    local musicTracks = p15.musicTracks

    local function v14(p16) -- line: 272
        p16:Stop()
        p16:Destroy()
    end

    for v15, v16 in musicTracks do
        local _ = v15 - 1

        v16:Stop()
        v16:Destroy()
    end

    table.clear(p15.musicTracks)
end

function self.setupAudioAmbience(p17) -- line: 281
    -- upvalues: AudioManager (copy), SoundService (copy), BedWarsAudioBuses (copy), GameSound (copy)
    local AmbientReverb = SoundService.AmbientReverb

    SoundService.AmbientReverb = Enum.ReverbType.Forest
    p17.sceneMaid:GiveTask(function() -- line: 284
        -- upvalues: AmbientReverb (copy), SoundService (copy)
        SoundService.AmbientReverb = AmbientReverb
    end)

    local v17 = AudioManager:playAudioPlayer(GameSound.HALLOWEEN_BOSS_AMBIENT_LOOP, {
        fadeInTime = 10,
        looped = true,
        volumeMultiplier = 0.7
    })

    if v17 then
        table.insert(p17.musicTracks, v17)
    end

    p17:delayForScene(10, function() -- line: 295
        -- upvalues: p17 (copy), AudioManager (copy), BedWarsAudioBuses (copy), GameSound (copy)
        local v18 = AudioManager:playAudioPlayer(GameSound.HALLOWEEN_2022_BOSS_MUSIC, {
            fadeInTime = 6,
            looped = true,
            bus = BedWarsAudioBuses.MATCH_MUSIC
        })

        if v18 then
            table.insert(p17.musicTracks, v18)
        end
    end)
end

function self.handleHeadBounce(p18, p19) -- line: 306
    -- upvalues: CollectionService (copy)
    local v19 = CollectionService:GetTagged("SkeletonBoss")[1]

    if not v19 then
        return nil
    end

    local state = p19.state

    if state == "dissassemble" then
        local dissassemble = p19.dissassemble

        if dissassemble ~= nil then
            dissassemble = dissassemble.duration
        end

        if dissassemble == 0 or dissassemble ~= dissassemble or not dissassemble then
            return nil
        end

        p18:headBounceDissassemble(v19, p19.dissassemble.duration)
    elseif state == "launch" then
        local launch = p19.launch

        if launch ~= nil then
            launch = launch.landingPosition
        end

        local v20 = not launch
        local v21

        if v20 then
            v21 = v20
        else
            local launch = p19.launch

            if launch ~= nil then
                launch = launch.duration
            end

            if launch == 0 or launch ~= launch then
                launch = false
            end

            local v22 = not launch

            if v22 then
                v21 = v22
            else
                local launch = p19.launch

                if launch ~= nil then
                    launch = launch.radius
                end

                if launch == 0 or launch ~= launch then
                    launch = false
                end

                v21 = not launch
            end
        end

        if v21 then
            return nil
        end

        p18:headBounceLaunch(p19.launch.landingPosition, p19.launch.radius, p19.launch.duration)
    elseif state == "landed" then
        local landed = p19.landed

        if landed ~= nil then
            landed = landed.landingPosition
        end

        if not landed then
            return nil
        end

        p18:headBounceLandedEffect(v19, p19.landed.landingPosition)
    elseif state == "reassemble" then
        local reassemble = p19.reassemble

        if reassemble ~= nil then
            reassemble = reassemble.duration
        end

        if reassemble == 0 or reassemble ~= reassemble or not reassemble then
            return nil
        end

        p18:headBounceReassemble(v19, p19.reassemble.duration)
    end
end

function self.headBounceDissassemble(p20, p21, p22) -- line: 374
    -- upvalues: AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), RunService (copy), TweenService (copy), Workspace (copy), GameSound (copy), MathUtil (copy), v3 (copy)
    p21.Archivable = true

    local Children = p21:GetChildren()

    local function v23(p23) -- line: 378
        return p23:IsA("BasePart")
    end

    local t5 = {}
    local n1 = 0

    for v24, v25 in Children do
        local _ = v24 - 1

        if v25:IsA("BasePart") == true then
            n1 += 1
            t5[n1] = v25
        end
    end

    local v26 = p21:FindFirstChild("3DClothing")

    if v26 ~= nil then
        local Children = v26:GetChildren()

        local function v27(p24) -- line: 395
            return p24:IsA("BasePart")
        end

        v26 = {}

        local n2 = 0

        for v28, v29 in Children do
            local _ = v28 - 1

            if v29:IsA("BasePart") == true then
                n2 += 1
                v26[n2] = v29
            end
        end
    end

    local t6 = {}
    local t7 = {}
    local t8 = {}

    if v26 ~= nil then
        for v30, v31 in v26 do
            local _ = v30 - 1

            if v31.Name ~= "Head" then
                local clone = v31:Clone()

                table.insert(t7, clone)
                clone:ClearAllChildren()
                clone.Parent = Workspace
                clone.Anchored = false
                clone.CanCollide = true
            end
        end
    end

    local function v32(p25) -- line: 431
        -- upvalues: t6 (copy), t7 (copy), t8 (copy), Workspace (copy), MathUtil (copy)
        if p25.Name == "HumanoidRootPart" or p25.Name == "Head" then
            return nil
        end

        local clone = p25:Clone()

        table.insert(t6, clone)
        t8[clone] = p25
        clone:ClearAllChildren()
        clone.Parent = Workspace
        clone.Anchored = false
        clone.CanCollide = true

        local v33

        for v34, v35 in t7 do
            local _ = v34 - 1

            if v35.Name == p25.Name == true then
                v33 = v35
                break
            end

            v33 = nil
        end

        if v33 then
            local WeldConstraint = Instance.new("WeldConstraint")

            WeldConstraint.Part0 = v33
            WeldConstraint.Part1 = clone
            WeldConstraint.Parent = v33
        end

        clone:ApplyImpulse(Vector3.new(MathUtil.randomFloatMaxInclusive(-1, 1), MathUtil.randomFloatMaxInclusive(0, 1), MathUtil.randomFloatMaxInclusive(-1, 1)).Unit * MathUtil.randomFloatMaxInclusive(20, 32) * clone.Mass)
    end

    for v38, v39 in t5 do
        v32(v39, v38 - 1, t5)
    end

    AudioManager:playAudio(GameSound.SKELETON_KIT_DISASSEMBLE, {
        rollOffMaxDistance = 300,
        rollOffMinDistance = 20,
        position = p21:GetPivot().Position,
        parent = p21
    })
    p20.actionStateVariables.reviveStateData = {
        clonedBodyParts = t6,
        clonedClothingParts = t7,
        clonedBodyPartToOriginalMap = t8
    }

    local Head = p21:FindFirstChild("Head")
    local v40 = if p21 == nil then p21 else p21:FindFirstChild("HumanoidRootPart")

    if Head and v40 then
        local clone = Head:Clone()

        clone.Anchored = false
        clone.CanCollide = false
        clone.CanTouch = false
        clone.CanQuery = false
        clone:SetAttribute("NoSuffocation", true)
        clone.Name = "SkeletonKit_HeadClone"

        local Children2 = clone:GetChildren()

        local function v41(p26) -- line: 506
            if p26:IsA("SpecialMesh") then
                return nil
            end

            p26:Destroy()
        end

        for v42, v43 in Children2 do
            local _ = v42 - 1

            if not v43:IsA("SpecialMesh") then
                v43:Destroy()
            end
        end

        clone.Parent = Workspace
        TweenService:Create(make("Highlight", {
            FillTransparency = 0.25,
            OutlineTransparency = 0,
            FillColor = v3,
            OutlineColor = v3,
            DepthMode = Enum.HighlightDepthMode.Occluded,
            Parent = clone
        }), TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            FillTransparency = 0.75
        }):Play()
        p20.actionStateVariables.reviveStateData.head = clone

        local v45 = p21:FindFirstChild("3DClothing")

        if v45 ~= nil then
            v45 = v45:FindFirstChild("Head")
        end

        if v45 then
            local clone2 = v45:Clone()

            clone2.CanCollide = false
            clone2.CanTouch = false
            clone2.CanQuery = false
            clone2.Parent = clone
            clone2.Name = "SkeletonKit_HeadClothingClone"
            p20.actionStateVariables.reviveStateData.headClothing = clone2

            local WeldConstraint = Instance.new("WeldConstraint")

            WeldConstraint.Part0 = clone2
            WeldConstraint.Part1 = clone
            WeldConstraint.Parent = clone2
        end

        p21.Archivable = false

        local t9 = {
            transparency = 1
        }

        KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(p21):addModifier(t9)

        if p21 ~= nil then
            p21:SetAttribute("DisableInvisibilityFootstepParticles", true)
        end

        local v46 = Maid.new()

        v46:GiveTask(function() -- line: 563
            -- upvalues: p21 (copy), t9 (copy), KnitClient (copy)
            KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(p21):removeModifier(t9)

            if p21 ~= nil then
                p21:SetAttribute("DisableInvisibilityFootstepParticles", false)
            end
        end)
        p20.actionStateVariables.reviveStateData.transparencyMaid = v46
        task.wait(p22)

        local connection

        connection = RunService.Heartbeat:Connect(function(_) -- line: 574
            -- upvalues: p20 (copy), p21 (copy), v40 (copy), clone (copy), connection (ref)
            local v47 = p21

            if p21 ~= nil then
                v47 = p21.Parent
            end

            local v48 = v47 == nil

            if not v48 then
                local v49 = v40

                if v40 ~= nil then
                    v49 = v40.Parent
                end

                v48 = v49 == nil or p21.PrimaryPart == nil
            end

            if v48 then
                connection:Disconnect()

                return nil
            end

            clone:PivotTo(v40:GetPivot() - Vector3.new(0, p20:getEntityHeightOffset() - clone.Size.Y / 2, 0))
        end)
        p20.actionStateVariables.reviveStateData.headFollowMaid = Maid.new()

        local headFollowMaid = p20.actionStateVariables.reviveStateData.headFollowMaid

        if headFollowMaid ~= nil then
            headFollowMaid:GiveTask(function() -- line: 603
                -- upvalues: connection (ref)
                connection:Disconnect()
            end)
        end
    end
end

function self.headBounceLaunch(p28, p29, p30, p31) -- line: 609
    p28:telegraphCircle(p30, p29, p31)
end

function self.headBounceLandedEffect(_, p33, p34) -- line: 612
    -- upvalues: AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.BlockStompShockwave:Clone()

    clone:PivotTo(CFrame.new(p34))
    clone.Parent = Workspace
    EffectUtil:scaleEffect({
        clone
    }, 4)
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 3
    })
    AudioManager:playAudio(GameSound.BLOCK_KICKER_KIT_STOMP)
    KnitClient.Controllers.ScreenShakeController:shake(p33:GetPivot().Position, Vector3.new(0, -1, 0), {
        magnitude = 2,
        cycles = 9,
        duration = 0.5,
        zMagnitude = 0.4
    })
end

function self.headBounceReassemble(p35, p36, p37) -- line: 628
    -- upvalues: AudioManager (copy), InQuad (copy), default2 (copy), GameSound (copy)
    if p35.actionStateVariables.reviveStateData == nil then
        return nil
    end

    local headFollowMaid = p35.actionStateVariables.reviveStateData.headFollowMaid

    if headFollowMaid ~= nil then
        headFollowMaid:DoCleaning()
    end

    if p35.actionStateVariables.reviveStateData.head then
        p35.actionStateVariables.reviveStateData.head.CanCollide = false
        p35.actionStateVariables.reviveStateData.head.CanTouch = false
        p35.actionStateVariables.reviveStateData.head.CanQuery = false
        p35.actionStateVariables.reviveStateData.head.Anchored = true
    end

    local clonedBodyParts = p35.actionStateVariables.reviveStateData.clonedBodyParts

    if clonedBodyParts ~= nil then
        local function v52(p38) -- line: 646
            p38.CanCollide = false
            p38.CanTouch = false
            p38.CanQuery = false
            p38.Anchored = true
        end

        for v53, v54 in clonedBodyParts do
            local _ = v53 - 1

            v54.CanCollide = false
            v54.CanTouch = false
            v54.CanQuery = false
            v54.Anchored = true
        end
    end

    local headFollowMaid2 = p35.actionStateVariables.reviveStateData.headFollowMaid

    if headFollowMaid2 ~= nil then
        headFollowMaid2:DoCleaning()
    end

    AudioManager:playAudio(GameSound.SKELETON_KIT_REASSEMBLE, {
        rollOffMaxDistance = 300,
        rollOffMinDistance = 20,
        position = p36:GetPivot().Position,
        parent = p36
    })

    local t10 = {}

    if p35.actionStateVariables.reviveStateData.head then
        t10[p35.actionStateVariables.reviveStateData.head] = p35.actionStateVariables.reviveStateData.head:GetPivot()
    end

    local clonedBodyParts2 = p35.actionStateVariables.reviveStateData.clonedBodyParts

    if clonedBodyParts2 ~= nil then
        for v55, v56 in clonedBodyParts2 do
            local _ = v55 - 1

            t10[v56] = v56:GetPivot()
        end
    end

    local Head = p36:FindFirstChild("Head")
    local v57 = default2(p37, InQuad, function(p39) -- line: 687
        -- upvalues: p35 (copy), t10 (copy), Head (copy)
        local reviveStateData = p35.actionStateVariables.reviveStateData

        if reviveStateData ~= nil then
            reviveStateData = reviveStateData.head
        end

        if reviveStateData then
            reviveStateData = Head

            if Head then
                reviveStateData = t10[p35.actionStateVariables.reviveStateData.head] ~= nil
            end
        end

        if reviveStateData then
            p35.actionStateVariables.reviveStateData.head:PivotTo(t10[p35.actionStateVariables.reviveStateData.head]:Lerp(Head:GetPivot(), p39))
        end

        local clonedBodyParts = p35.actionStateVariables.reviveStateData.clonedBodyParts

        if clonedBodyParts ~= nil then
            for v58, v59 in clonedBodyParts do
                local _ = v58 - 1
                local clonedBodyPartToOriginalMap = p35.actionStateVariables.reviveStateData.clonedBodyPartToOriginalMap

                if clonedBodyPartToOriginalMap ~= nil then
                    clonedBodyPartToOriginalMap = clonedBodyPartToOriginalMap[v59]
                end

                if clonedBodyPartToOriginalMap then
                    v59:PivotTo(t10[v59]:Lerp(clonedBodyPartToOriginalMap:GetPivot(), p39))
                end
            end
        end
    end, 0, 1):Play()

    task.wait(p37)
    v57:Cancel()

    local transparencyMaid = p35.actionStateVariables.reviveStateData.transparencyMaid

    if transparencyMaid ~= nil then
        transparencyMaid:DoCleaning()
    end

    local head = p35.actionStateVariables.reviveStateData.head

    if head ~= nil then
        head:Destroy()
    end

    local clonedBodyParts3 = p35.actionStateVariables.reviveStateData.clonedBodyParts

    if clonedBodyParts3 ~= nil then
        local function v60(p40) -- line: 739
            return p40:Destroy()
        end

        for v61, v62 in clonedBodyParts3 do
            local _ = v61 - 1

            v62:Destroy()
        end
    end

    local clonedClothingParts = p35.actionStateVariables.reviveStateData.clonedClothingParts

    if clonedClothingParts ~= nil then
        local function v63(p41) -- line: 748
            return p41:Destroy()
        end

        for v64, v65 in clonedClothingParts do
            local _ = v64 - 1

            v65:Destroy()
        end
    end

    p35.actionStateVariables.reviveStateData = nil
end

function self.handleRandomWalk(p42, p43) -- line: 757
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local v66 = CollectionService:GetTagged("SkeletonBoss")[1]

    if not v66 then
        return nil
    end

    local Animator = v66.Humanoid:FindFirstChildOfClass("Animator")

    if not Animator then
        return nil
    end

    if p43.start then
        local v67 = Maid.new()
        local v68 = make("Animation", {
            AnimationId = p43.mode == "run" and "rbxassetid://507767714" or "rbxassetid://507777826"
        })

        v67:GiveTask(v68)

        local track = Animator:LoadAnimation(v68)

        v67:GiveTask(track)
        track.Looped = true
        track.Priority = Enum.AnimationPriority.Movement
        track:Play()
        v67:GiveTask(function() -- line: 777
            -- upvalues: track (copy)
            track:Stop()
            track:Destroy()
        end)

        local Position = v66:GetPivot().Position
        local v70 = Position - Vector3.new(0, p42:getEntityHeightOffset(), 0)

        AudioManager:playAudio(GameSound.SKELETON_ATTACK_2, {
            rollOffMaxDistance = 300,
            volumeMultiplier = 1.3,
            position = Position
        })

        local clone = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

        clone.Position = v70
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 2,
            sizeMultiplier = 3
        })

        local t12 = {
            GameSound.SKELETON_FOOTSTEP_1,
            GameSound.SKELETON_FOOTSTEP_2,
            GameSound.SKELETON_FOOTSTEP_3,
            GameSound.SKELETON_FOOTSTEP_4
        }
        local v71 = task.spawn(function() -- line: 799
            -- upvalues: v66 (copy), t12 (copy), AudioManager (copy)
            local n3 = 0

            while true do
                local v72 = task.wait(0.45)

                if v72 ~= 0 and v72 == v72 and v72 then
                    AudioManager:playAudio(t12[n3 % #t12 + 1], {
                        rollOffMaxDistance = 200,
                        volumeMultiplier = 1.6,
                        playbackSpeedMultiplier = 0.7,
                        position = v66:GetPivot().Position
                    })
                    n3 += 1
                    continue
                end

                break
            end
        end)

        v67:GiveTask(function() -- line: 815
            -- upvalues: v71 (copy)
            return task.cancel(v71)
        end)
        p42.actionStateVariables.randomWalkAnimationMaid = v67
    else
        local randomWalkAnimationMaid = p42.actionStateVariables.randomWalkAnimationMaid

        if randomWalkAnimationMaid ~= nil then
            randomWalkAnimationMaid:DoCleaning()
        end

        p42.actionStateVariables.randomWalkAnimationMaid = nil
    end
end

function self.spawnBoneObstacle(p44, p45) -- line: 827
    -- upvalues: AudioManager (copy), GameQueryUtil (copy), Linear (copy), Maid (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), default3 (copy), GameSound (copy)
    local v73 = Maid.new()
    local v74 = make("Model", {
        Name = "WallModel",
        Parent = Workspace
    })
    local v75 = make("Part", {
        Name = "WallPart",
        Anchored = true,
        CanCollide = false,
        CanTouch = true,
        CanQuery = false,
        Transparency = 1,
        Parent = v74
    })

    v74.PrimaryPart = v75
    AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_FOG_LOOP, {
        rollOffMaxDistance = 400,
        volumeMultiplier = 0.8,
        parent = v75
    })

    local v79 = Vector3.new(math.abs(p45.travelDirection.X), math.abs(p45.travelDirection.Y), (math.abs(p45.travelDirection.Z)))
    local v80 = p45.pos1 - p45.pos2
    local v83 = Vector3.new(math.abs(v80.X), 0, (math.abs(v80.Z)))
    local v84 = if v83.X == 0 then 0 else 90

    v75.Size = v79 * 3.2 + v83 + Vector3.new(0, 2, 0)

    local v87 = p45.pos1:Lerp(p45.pos2, 0.5) + Vector3.new(0, v75.Size.Y / 2, 0)

    v75.CFrame = CFrame.new(v87)
    v74:PivotTo(CFrame.new(v87))

    local v88 = false
    local n4 = 0

    while true do
        if v88 then
            n4 += 1
        else
            v88 = true
        end

        if not (n4 < 8) then
            break
        end

        local clone = ReplicatedStorage.Assets.Misc.Bone:Clone()

        clone.Size *= 3
        clone.Position = v87 + Vector3.new(if v84 == 90 then n4 * 18 else 0, 0, if v84 == 90 then 0 else n4 * 18)
        clone.Rotation = Vector3.new(90, 0, v84)
        clone.Parent = v75
        make("WeldConstraint", {
            Part0 = v75,
            Part1 = clone,
            Parent = v75
        })
        GameQueryUtil:setQueryIgnored(clone, true)

        local clone2 = ReplicatedStorage.Assets.Misc.Bone:Clone()

        clone2.Size *= 3
        clone2.Position = v87 + Vector3.new(if v84 == 90 then -n4 * 18 else 0, 0, if v84 == 90 then 0 else -n4 * 18)
        clone2.Rotation = Vector3.new(90, 0, v84)
        clone2.Parent = v75
        make("WeldConstraint", {
            Part0 = v75,
            Part1 = clone2,
            Parent = v75
        })
        GameQueryUtil:setQueryIgnored(clone2, true)
    end

    GameQueryUtil:setQueryIgnored(v75, true)
    GameQueryUtil:setQueryIgnored(v74, true)

    local v93 = p45.travelDistance / p45.travelSpeed
    local v94 = v87 + p45.travelDirection * p45.travelDistance
    local v95 = default2(v93, Linear, function(p46) -- line: 908
        -- upvalues: v74 (copy), v87 (copy), v94 (copy)
        v74:PivotTo(CFrame.new(v87:Lerp(v94, p46)))
    end)

    v73:GiveTask(v75.Touched:Connect(function(p47) -- line: 911
        -- upvalues: p44 (copy), AudioManager (copy), Players (copy), default3 (copy), GameSound (copy)
        local Character = Players.LocalPlayer.Character

        if not Character or not p47:IsDescendantOf(Character) or os.time() - p44.lastHitBoneObstacleTime < 1 then
            return nil
        end

        p44.lastHitBoneObstacleTime = os.time()
        AudioManager:playAudio(GameSound.SKELETON_ATTACK_1)
        default3.Client:GetNamespace("Halloween2025Remotes"):Get("HitBoneObstacle"):SendToServer()
    end))
    task.spawn(function() -- line: 926
        -- upvalues: v73 (copy), v74 (copy), v95 (copy)
        v95:Wait()
        v74:Destroy()
        v73:DoCleaning()
    end)
end

function self.setupSceneLighting(_) -- line: 932
    -- upvalues: KnitClient (copy), HalloweenEventEnvironment (copy)
    KnitClient.Controllers.EnvironmentController:setupEnvironment(HalloweenEventEnvironment, 100)
end

function self.routeBossAction(p49, p50, p51) -- line: 935
    -- upvalues: AudioManager (copy), CollectionService (copy), AnimationType (copy), GameAnimationUtil (copy), SkeletonBossAction (copy), GameSound (copy)
    if p50 == SkeletonBossAction.HEAD_BOUNCE then
        p49:handleHeadBounce(p51)
    elseif p50 == SkeletonBossAction.RANDOM_WALK then
        p49:handleRandomWalk(p51)
    elseif p50 == SkeletonBossAction.BONE_THROW then
        local v96 = CollectionService:GetTagged("SkeletonBoss")[1]

        if not v96 then
            return nil
        end

        local Animator = v96.Humanoid:FindFirstChildOfClass("Animator")

        if not Animator then
            return nil
        end

        AudioManager:playAudio(GameSound.WITCH_BROOM_DISMOUNT, {
            rollOffMinDistance = 360,
            rollOffMaxDistance = 500,
            parent = v96
        })
        GameAnimationUtil:playAnimation(Animator, AnimationType.SPEAR_THROW, {
            speed = 1.2
        })
    elseif p50 == SkeletonBossAction.GAS_CLOUD_CURSE then
        local v97 = CollectionService:GetTagged("SkeletonBoss")[1]

        if not v97 then
            return nil
        end

        local Animator = v97.Humanoid:FindFirstChildOfClass("Animator")

        if not Animator then
            return nil
        end

        GameAnimationUtil:playAnimation(Animator, AnimationType.WAND_CAST, {
            speed = 1
        })
    elseif p50 == SkeletonBossAction.BONE_OBSTACLE then
        if not CollectionService:GetTagged("SkeletonBoss")[1] then
            return nil
        end

        p49:spawnBoneObstacle(p51)
    elseif p50 == SkeletonBossAction.GRASPING_HANDS then
        p49:handleGraspingHands(p51)
    elseif p50 == SkeletonBossAction.SKULL_TOSS then
        p49:handleSkullToss(p51)
    end
end

function self.handleGraspingHands(p52, p53) -- line: 999
    -- upvalues: CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), SkeletonBossConfigs (copy), EffectUtil (copy)
    local GraspingHandsAction = SkeletonBossConfigs.GraspingHandsAction
    local v98 = CollectionService:GetTagged("SkeletonBoss")[1]

    if v98 ~= nil then
        v98 = v98.Humanoid:FindFirstChildOfClass("Animator")
    end

    if v98 then
        GameAnimationUtil:playAnimation(v98, AnimationType.WAND_CAST)
    end

    for _, v99 in p53.positions do
        p52:telegraphCircle(GraspingHandsAction.RADIUS, v99, GraspingHandsAction.TELEGRAPH_DURATION)

        local clone = ReplicatedStorage.Assets.Effects.GroudCrack:Clone()

        clone.Position = v99
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = GraspingHandsAction.TELEGRAPH_DURATION + GraspingHandsAction.HOLD_DURATION,
            sizeMultiplier = GraspingHandsAction.RADIUS / 4
        })
        task.delay(GraspingHandsAction.TELEGRAPH_DURATION, function() -- line: 1019
            -- upvalues: p52 (copy), v99 (copy)
            return p52:spawnGraspingHand(v99)
        end)
    end
end

function self.spawnGraspingHand(_, p55) -- line: 1024
    -- upvalues: AudioManager (copy), InQuad (copy), Linear (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), SkeletonBossConfigs (copy), GameSound (copy), EffectUtil (copy), getUprightRotation (copy)
    local GraspingHandsAction = SkeletonBossConfigs.GraspingHandsAction
    local v100 = make("Model", {
        Name = "MarrowGraspingHand",
        Parent = Workspace
    })
    local v101 = table.create(5, 0)

    local function v102(_, p57) -- line: 1034
        -- upvalues: p55 (copy), GraspingHandsAction (copy), v100 (copy), ReplicatedStorage (copy), getUprightRotation (copy)
        local clone = ReplicatedStorage.Assets.Misc.Bone:Clone()

        clone.Size *= 2.5
        clone.Anchored = true
        clone.CanCollide = false
        clone.CanQuery = false
        clone.CanTouch = false
        clone.Parent = v100

        local v103 = p57 / 5 * 3.141592653589793 * 2
        local v106 = p55 + Vector3.new(math.cos(v103), 0, (math.sin(v103))) * (GraspingHandsAction.RADIUS * 0.7)

        return {
            bone = clone,
            base = CFrame.lookAt(v106, (Vector3.new(p55.X, v106.Y, p55.Z))),
            length = math.max(clone.Size.X, clone.Size.Y, clone.Size.Z),
            upright = getUprightRotation(clone.Size)
        }
    end

    local v109 = table.create(#v101)

    for v110, v111 in v101 do
        v109[v110] = v102(v111, v110 - 1, v101)
    end

    local function v112(p58, p59) -- line: 1065
        -- upvalues: v109 (copy)
        for _, v113 in v109 do
            local base = v113.base
            local v115 = Vector3.new(0, (p58 - 1) * v113.length, 0)
            local v116 = CFrame.Angles(-p59, 0, 0)
            local v117 = CFrame.new(0, v113.length / 2, 0)
            local upright = v113.upright

            v113.bone.CFrame = (base + v115) * v116 * v117 * upright
        end
    end

    v112(0, 0)
    AudioManager:playAudio(GameSound.SKELETON_EMERGE, {
        rollOffMaxDistance = 200,
        volumeMultiplier = 1.4,
        position = p55
    })

    local clone = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

    clone.Position = p55
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 2,
        sizeMultiplier = 2
    })
    default2(0.15, Linear, function(p60) -- line: 1089
        -- upvalues: v112 (copy)
        return v112(p60, p60 * 0.6)
    end)
    task.delay(GraspingHandsAction.HOLD_DURATION, function() -- line: 1093
        -- upvalues: v100 (copy), v112 (copy), InQuad (copy), default2 (copy)
        default2(0.4, InQuad, function(p61) -- line: 1094
            -- upvalues: v112 (copy)
            return v112(1 - p61, 0.6 * (1 - p61))
        end)
        task.delay(0.4, function() -- line: 1097
            -- upvalues: v100 (copy)
            return v100:Destroy()
        end)
    end)
end

function self.handleSkullToss(p62, p63) -- line: 1102
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), getSkullTossPosition (copy), SkeletonBossConfigs (copy), GameSound (copy), EffectUtil (copy), v3 (copy)
    local SkullTossAction = SkeletonBossConfigs.SkullTossAction
    local v118 = CollectionService:GetTagged("SkeletonBoss")[1]

    if not v118 then
        return nil
    end

    local Head = v118:FindFirstChild("Head")
    local v119 = v118:FindFirstChild("3DClothing")

    if v119 ~= nil then
        v119 = v119:FindFirstChild("Head")
    end

    if p63.state == "return" then
        p62:returnSkull(Head)

        return nil
    end

    local waypoints, startTime = p63.waypoints, p63.startTime

    if not waypoints or startTime == nil then
        return nil
    else
        local skullToss = p62.skullToss

        if skullToss ~= nil then
            skullToss.maid:DoCleaning()
        end
    end

    local v121 = Maid.new()
    local Animator = v118.Humanoid:FindFirstChildOfClass("Animator")

    if Animator then
        GameAnimationUtil:playAnimation(Animator, AnimationType.SPEAR_THROW, {
            speed = 1.2
        })
    end

    AudioManager:playAudio(GameSound.SKELETON_ATTACK_3, {
        rollOffMaxDistance = 300,
        volumeMultiplier = 1.3,
        position = v118:GetPivot().Position
    })

    local t13 = {}

    if Head then
        table.insert(t13, Head)
    end

    if v119 then
        table.insert(t13, v119)

        for v122, descendant in (v119:GetDescendants()) do
            local _ = v122 - 1

            if descendant:IsA("BasePart") then
                table.insert(t13, descendant)
            end
        end
    end

    for _, v123 in t13 do
        if v123:IsA("BasePart") then
            v123.LocalTransparencyModifier = 1
            v121:GiveTask(function() -- line: 1163
                -- upvalues: v123 (copy)
                v123.LocalTransparencyModifier = 0

                return v123.LocalTransparencyModifier
            end)
        end
    end

    local clone = ReplicatedStorage.Assets.Misc.HalloweenSkull:Clone()

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    local ExtentsSize = clone:GetExtentsSize()

    clone:ScaleTo(clone:GetScale() * (SkullTossAction.SIZE / math.max(ExtentsSize.X, ExtentsSize.Y, ExtentsSize.Z)))
    make("Highlight", {
        FillTransparency = 0.75,
        OutlineTransparency = 0,
        FillColor = v3,
        OutlineColor = v3,
        DepthMode = Enum.HighlightDepthMode.Occluded,
        Parent = clone
    })
    clone.Parent = Workspace
    v121:GiveTask(clone)
    p62.skullToss = {
        maid = v121,
        skull = clone
    }

    local v124 = waypoints[1].Y - SkullTossAction.SIZE / 2
    local v125 = make("Part", {
        Transparency = 0.5,
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        CastShadow = false,
        Shape = Enum.PartType.Cylinder,
        Size = Vector3.new(0.2, SkullTossAction.SIZE, SkullTossAction.SIZE),
        Color = Color3.fromRGB(0, 0, 0),
        Material = Enum.Material.SmoothPlastic,
        Parent = Workspace
    })

    v121:GiveTask(v125)

    local v126 = waypoints[1]
    local n5 = 0
    local n6 = 0

    v121:GiveTask(RunService.RenderStepped:Connect(function(p64) -- line: 1215
        -- upvalues: SkullTossAction (copy), waypoints (copy), startTime (copy), clone (copy), v124 (copy), v125 (copy), v126 (ref), n5 (ref), n6 (ref), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), getSkullTossPosition (copy), GameSound (copy), EffectUtil (copy)
        local v127 = Workspace:GetServerTimeNow() - startTime

        if SkullTossAction.BOUNCE_DURATION < v127 then
            return nil
        end

        local v128 = getSkullTossPosition(waypoints, v127)
        local v129 = (v128 - v126) * Vector3.new(1, 0, 1)
        local v130 = if v129.Magnitude > 0.01 then CFrame.lookAt(v128, v128 + v129) else CFrame.new(v128)

        n6 -= p64 * 12
        clone:PivotTo(v130 * CFrame.Angles(n6, 0, 0))
        v125.CFrame = CFrame.new(v128.X, v124 + 0.15, v128.Z) * CFrame.Angles(0, 0, 1.5707963267948966)
        v126 = v128

        local v135 = math.floor(v127 * SkullTossAction.SPEED / SkullTossAction.HOP_LENGTH)

        if v135 == n5 then
            return
        end

        n5 = v135
        AudioManager:playAudio(GameSound.HALLOWEEN_LUCKY_BLOCK_BOUNCE, {
            rollOffMaxDistance = 150,
            playbackSpeedMultiplier = 0.8,
            position = v128
        })

        local clone2 = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

        clone2.Position = Vector3.new(v128.X, v124, v128.Z)
        clone2.Parent = Workspace
        EffectUtil:playEffects({
            clone2
        }, nil, {
            destroyAfterSec = 2,
            sizeMultiplier = 2
        })
    end))
end

function self.returnSkull(p65, p66) -- line: 1253
    -- upvalues: AudioManager (copy), InQuad (copy), default2 (copy), SkeletonBossConfigs (copy), GameSound (copy)
    local skullToss = p65.skullToss

    if not skullToss then
        return nil
    end

    local maid, skull = skullToss.maid, skullToss.skull
    local RETURN_DURATION = SkeletonBossConfigs.SkullTossAction.RETURN_DURATION

    if p66 then
        local Pivot = skull:GetPivot()

        default2(RETURN_DURATION, InQuad, function(p67) -- line: 1264
            -- upvalues: p66 (copy), skull (copy), Pivot (copy)
            if not skull.Parent then
                return nil
            end

            skull:PivotTo(Pivot:Lerp(p66.CFrame, p67))
        end)
    end

    task.delay(RETURN_DURATION, function() -- line: 1271
        -- upvalues: p65 (copy), p66 (copy), skullToss (copy), maid (copy), AudioManager (copy), GameSound (copy)
        local SKELETON_KIT_REASSEMBLE = GameSound.SKELETON_KIT_REASSEMBLE
        local v136 = p66

        if p66 ~= nil then
            v136 = p66.Position
        end

        local t15 = {
            position = v136
        }

        t15.rollOffMaxDistance = 300
        AudioManager:playAudio(SKELETON_KIT_REASSEMBLE, t15)
        maid:DoCleaning()

        if p65.skullToss == skullToss then
            p65.skullToss = nil
        end
    end)
end

function self.telegraphCircle(_, p69, p70, p71, p72) -- line: 1289
    -- upvalues: Maid (copy), make (copy), TweenService (copy), Workspace (copy)
    local v137 = if p72 == nil then 0.75 else p72
    local v138 = Maid.new()
    local v140 = Vector3.new(0, v137 / 2, 0)
    local v143 = make("Part", {
        CFrame = CFrame.new(p70 + v140) * CFrame.Angles(0, 0, 1.5707963267948966),
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        Shape = Enum.PartType.Cylinder,
        Size = Vector3.new(v137, p69 * 2, p69 * 2),
        Material = Enum.Material.ForceField,
        Transparency = 0.2,
        Color = Color3.fromRGB(255, 41, 0),
        Parent = Workspace
    })

    v138:GiveTask(v143)

    local clone = v143:Clone()

    clone.Material = Enum.Material.Neon
    clone.Size = Vector3.new(0.6, 0, 0)
    clone.Transparency = 0.6
    clone.Parent = Workspace
    v138:GiveTask(clone)

    local v144 = TweenService:Create(clone, TweenInfo.new(p71), {
        Size = v143.Size
    })

    v144.Completed:Connect(function() -- line: 1321
        -- upvalues: v138 (copy)
        v138:DoCleaning()
    end)
    v144:Play()
end

function self.getEntityHeightOffset(p73) -- line: 1326
    -- upvalues: CollectionService (copy)
    if p73.entityHeightOffset ~= nil then
        return p73.entityHeightOffset
    end

    local v145 = CollectionService:GetTagged("SkeletonBoss")[1]

    if v145 and v145.PrimaryPart then
        p73.entityHeightOffset = v145.Humanoid.HipHeight + v145.PrimaryPart.Size.Y / 2

        return p73.entityHeightOffset
    end

    return 0
end

KnitClient.CreateController(self.new())

return nil
