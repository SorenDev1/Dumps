-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, DeviceUtil, RandomUtil = out.AudioCategory, out.AnimationUtil, out.DeviceUtil, out.RandomUtil
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, SoundService = services.CollectionService, services.Players, services.ReplicatedStorage, services.SoundService
local TweenService, Workspace = services.TweenService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local FadeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "fade", "fade-util").FadeUtil
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local HalloweenStageConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-stage-config").HalloweenStageConfig
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseSceneController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "base-scene-controller").BaseSceneController
local HalloweenQuestTracker = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "halloween-quest-tracker").HalloweenQuestTracker
local STAGE_2_ENVRIONMENT = RuntimeLib.import(script, script.Parent.Parent.Parent, "halloween-2024", "environments", "halloween-stage2-environment").STAGE_2_ENVRIONMENT
local _ = {
    fadeInDuration = 0.5,
    fadeOutDuration = 0.5,
    fadeWaitDuration = 1
}
local t1 = {
    GameSound.SPIDER_ATTACK_1,
    GameSound.SPIDER_ATTACK_2,
    GameSound.SPIDER_ATTACK_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 49
        return "Halloween2025Stage2SceneController"
    end,
    __index = BaseSceneController
})

self.__index = self

function self.new(...) -- line: 55
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 59
    -- upvalues: Maid (copy), SceneKey (copy), BaseSceneController (copy)
    BaseSceneController.constructor(p1, SceneKey.HALLOWEEN_2025_STAGE_2)
    p1.Name = "Halloween2025Stage2Scene"
    p1.sceneMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 64
    -- upvalues: BaseSceneController (copy)
    BaseSceneController.KnitStart(p2)
end

function self.onSceneLoadingScreenStart(_) -- line: 67
end

function self.onSceneStart(p4) -- line: 69
    -- upvalues: default (copy), AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), src2 (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), HalloweenStageConfig (copy), default3 (copy), GameSound (copy), HalloweenQuestTracker (copy), STAGE_2_ENVRIONMENT (copy), t1 (copy)
    p4:setupAudioAmbience()
    p4:setUpDoorPrompt()
    KnitClient.Controllers.EnvironmentController:setupEnvironment(STAGE_2_ENVRIONMENT)
    p4.sceneMaid:GiveTask(WatchCollectionTag("hanging", function(p5) -- line: 73
        -- upvalues: AudioManager (copy), GameSound (copy)
        local PrimaryPart = p5.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if PrimaryPart then
            AudioManager:playAudio(GameSound.SKELETON_EMERGE, {
                position = PrimaryPart
            })
        end
    end))
    p4.sceneMaid:GiveTask(ClientSyncEvents.ProjectileHit:connect(function(p6) -- line: 85
        -- upvalues: AudioManager (copy), CollectionService (copy), Players (copy), GameSound (copy)
        if p6:isCancelled() then
            return nil
        end

        local shooter = p6.shooter

        if shooter ~= nil then
            shooter = shooter:getInstance()
        end

        if shooter == Players.LocalPlayer.Character and p6.hitData.part and CollectionService:HasTag(p6.hitData.part, "FloatingRock") then
            AudioManager:playAudio(GameSound.ROCK_CRUMBLE_2)
        end
    end))
    p4.sceneMaid:GiveTask(default3.Client:Get("HangingSkeletonAttack"):Connect(function(p7) -- line: 101
        -- upvalues: AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local PrimaryPart = p7.target.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        local PrimaryPart2 = p7.guardian.PrimaryPart

        if PrimaryPart2 ~= nil then
            PrimaryPart2 = PrimaryPart2.Position
        end

        if not PrimaryPart or not PrimaryPart2 then
            return nil
        end

        local v3 = PrimaryPart * Vector3.new(1, 0, 1)
        local v4 = Vector3.new(0, PrimaryPart2.Y, 0)

        p7.guardian.PrimaryPart.CFrame = CFrame.new(PrimaryPart2, v3 + v4)
        AnimationUtil:playAnimation(p7.guardian, GameAnimationUtil:getAssetId(AnimationType.GREAT_HAMMER_SWING_1))
        AudioManager:playAudio(GameSound.SKELETON_ATTACK_1, {
            position = PrimaryPart2
        })
    end))
    p4.sceneMaid:GiveTask(default3.Client:Get("FloatingRockHit"):Connect(function(p8) -- line: 132
        -- upvalues: p4 (copy)
        if p8.target then
            p4:rockFallAnimation(p8.rock, p8.target)
        else
            p4:rockShakeAnimation(p8.rock)
        end
    end))
    p4.sceneMaid:GiveTask(default3.Client:Get("SpiderCacoonHit"):Connect(function(p9) -- line: 139
        -- upvalues: ReplicatedStorage (copy), Workspace (copy)
        local position = p9.position

        if not position then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.SpiderWebDebris:Clone()

        clone.Parent = Workspace
        clone:PivotTo(CFrame.new(position))

        local Children = clone:GetChildren()

        local function v5(p10) -- line: 146
            if p10:IsA("Part") or p10:IsA("MeshPart") then
                p10.Anchored = false
            end
        end

        for v6, v7 in Children do
            local _ = v6 - 1

            if v7:IsA("Part") or v7:IsA("MeshPart") then
                v7.Anchored = false
            end
        end

        task.delay(2, function() -- line: 154
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end))
    ClientSyncEvents.ProjectileHit:connect(function(p11) -- line: 159
        -- upvalues: AudioManager (copy), CollectionService (copy), Players (copy), GameSound (copy)
        if p11:isCancelled() then
            return nil
        end

        local shooter = p11.shooter

        if shooter ~= nil then
            shooter = shooter:getInstance()
        end

        if shooter == Players.LocalPlayer.Character and p11.hitData.part and CollectionService:HasTag(p11.hitData.part, "FloatingRock") then
            AudioManager:playAudio(GameSound.ROCK_CRUMBLE_2)
        end
    end)
    p4.sceneMaid:GiveTask(default3.Client:Get("SpiderEggBreak"):Connect(function(p12) -- line: 175
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local clone = ReplicatedStorage.Assets.Effects.EggExplosion:Clone()

        clone.Parent = Workspace
        clone.Position = p12.position
        AudioManager:playAudio(GameSound.GLUE_ENCHANT_02, {
            rollOffMaxDistance = 220,
            volumeMultiplier = 2,
            position = p12.position
        })

        local Descendants = clone:GetDescendants()

        local function v8(p13) -- line: 185
            if p13:IsA("ParticleEmitter") then
                p13:Emit(30)
            end
        end

        for v9, v10 in Descendants do
            local _ = v9 - 1

            if v10:IsA("ParticleEmitter") then
                v10:Emit(30)
            end
        end

        task.delay(0.7, function() -- line: 193
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end))
    p4.sceneMaid:GiveTask(default3.Client:Get("SpiderGuardianAction"):Connect(function(p14) -- line: 197
        -- upvalues: p4 (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local target = p14.target

        if target ~= nil then
            target = target.PrimaryPart

            if target ~= nil then
                target = target.Position
            end
        end

        if target then
            local PrimaryPart = p14.guardian.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            target = PrimaryPart
        end

        if target then
            local PrimaryPart = p14.guardian.PrimaryPart
            local v11 = TweenInfo.new(0.3)
            local PrimaryPartPosition = p14.guardian.PrimaryPart.Position
            local PrimaryPartPosition2 = p14.target.PrimaryPart.Position
            local v12 = Vector3.new(0, p14.guardian.PrimaryPart.Position.Y, 0)

            TweenService:Create(PrimaryPart, v11, {
                CFrame = CFrame.new(PrimaryPartPosition, PrimaryPartPosition2 * Vector3.new(1, 0, 1) + v12)
            }):Play()
        end

        local action = p14.action

        if action == "MELEE" then
            AnimationUtil:playAnimation(p14.guardian, GameAnimationUtil:getAssetId(AnimationType.WARRIOR_SPIDER_ATTACK_1))

            local SPIDER_ATTACK_2 = GameSound.SPIDER_ATTACK_2
            local PrimaryPart = p14.guardian.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            AudioManager:playAudio(SPIDER_ATTACK_2, {
                position = PrimaryPart,
                volumeMultiplier = 1,
                rollOffMaxDistance = 220,
                rollOffMinDistance = 110
            })
        else
            local v13 = action == "RANGE"
            local target, v14

            if v13 then
                target = p14.target
            else
                v14 = action == "ABILITY"
            end

            if (not v13 or target) and (v13 or v14) then
                if v13 then
                    p4:rangeAttackAnimation(p14.guardian, p14.target)
                else
                    local SPIDER_ATTACK_3 = GameSound.SPIDER_ATTACK_3
                    local PrimaryPart = p14.guardian.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position
                    end

                    AudioManager:playAudio(SPIDER_ATTACK_3, {
                        position = PrimaryPart,
                        volumeMultiplier = 1,
                        rollOffMaxDistance = 220,
                        rollOffMinDistance = 110
                    })
                    AnimationUtil:playAnimation(p14.guardian, GameAnimationUtil:getAssetId(AnimationType.WARRIOR_SPIDER_ATTACK_2))
                    task.delay(1, function() -- line: 266
                        -- upvalues: p14 (copy), KnitClient (copy)
                        KnitClient.Controllers.ScreenShakeController:shake(p14.guardian.PrimaryPart.Position, Vector3.new(0, -1, 0), {
                            magnitude = 1,
                            cycles = 4,
                            duration = 0.3
                        })
                    end)
                end
            end
        end
    end))
    p4.sceneMaid:GiveTask(default3.Client:Get("StageTwoGateOpen"):Connect(function() -- line: 277
        -- upvalues: p4 (copy)
        p4:gateOpenCutScene()
    end))
    p4.sceneMaid:GiveTask(WatchCollectionTag("FloatingRock", function(p15) -- line: 281
        -- upvalues: RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        task.spawn(function() -- line: 282
            -- upvalues: p15 (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
            task.wait(math.random() * 20)

            while true do
                local v15 = task.wait(math.random() * 5 + 20)

                if v15 ~= 0 and v15 == v15 then
                    v15 = v15 and p15:IsDescendantOf(Workspace)
                end

                if v15 ~= 0 and v15 == v15 and v15 then
                    AudioManager:playAudio(RandomUtil.fromList(unpack({
                        GameSound.ROCK_CRUMBLE_1,
                        GameSound.ROCK_CRUMBLE_2,
                        GameSound.ROCK_CRUMBLE_3
                    })), {
                        volumeMultiplier = 0.5,
                        rollOffMaxDistance = 110,
                        rollOffMinDistance = 50,
                        position = p15.Position
                    })

                    local clone = ReplicatedStorage.Assets.Effects.FallingRockEffect:Clone()

                    clone:PivotTo(p15.CFrame)
                    clone.Parent = Workspace

                    local Children = clone:GetChildren()

                    local function v16(p16) -- line: 302
                        if p16:IsA("Part") or p16:IsA("WedgePart") then
                            p16.Anchored = false
                        end
                    end

                    for v17, v18 in Children do
                        local _ = v17 - 1

                        if v18:IsA("Part") or v18:IsA("WedgePart") then
                            v18.Anchored = false
                        end
                    end

                    task.delay(2, function() -- line: 310
                        -- upvalues: clone (copy)
                        clone:Destroy()
                    end)
                    continue
                end

                break
            end
        end)
    end))
    p4.sceneMaid:GiveTask(WatchCollectionTag("SpitterSpider", function(p17) -- line: 316
        -- upvalues: ReplicatedStorage (copy)
        local StringAttached = p17:GetAttribute("StringAttached")
        local clone, PrimaryPart, v19

        if StringAttached == 0 then
            v19 = true
        elseif StringAttached ~= StringAttached or StringAttached == "" then
            v19 = true
        elseif StringAttached then
            clone = ReplicatedStorage.Assets.Effects.SpiderString:Clone()
            PrimaryPart = p17.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            v19 = false
        else
            v19 = true
        end

        if v19 then
            return
        end

        if not PrimaryPart then
            return nil
        end

        clone.Position = PrimaryPart + Vector3.new(0, 4, 0)
        clone.Parent = p17
    end))

    local t9 = {
        {
            completed = false,
            description = "Collect and place Crystals on the Door",
            currentProgress = 0,
            totalProgress = HalloweenStageConfig.STAGE2_CRYSTAL_AMOUNT
        }
    }
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.ViewportSize.Y
    end

    if CurrentCamera == nil then
        CurrentCamera = 374
    end

    local v20 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v20 then
        default.Warn("Halloween2025Stage2SceneController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    local v21 = src2.mount(src2.createElement(HalloweenQuestTracker, {
        ProgressAttribute = "CrystalsDeposited",
        CurrentTasks = t9,
        ScreenSizeY = CurrentCamera,
        ProgressInstance = p4.sceneAssets
    }), v20)

    p4.sceneMaid:GiveTask(function() -- line: 360
        -- upvalues: v21 (copy), src2 (copy)
        src2.unmount(v21)
    end)
    p4.sceneMaid:GiveTask(default3.Client:Get("WarriorSpiderAttack"):Connect(function(p18) -- line: 363
        -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), t1 (copy)
        local PrimaryPart = p18.model.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if PrimaryPart then
            AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
                volumeMultiplier = 0.7,
                rollOffMaxDistance = 110,
                rollOffMinDistance = 50,
                position = PrimaryPart,
                category = AudioCategory.GAMEPLAY
            })
        end

        AnimationUtil:playAnimation(p18.model, GameAnimationUtil:getAssetId(AnimationType.WARRIOR_SPIDER_ATTACK_1))
    end))
    p4.sceneMaid:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p19) -- line: 380
        -- upvalues: AudioManager (copy), CollectionService (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if CollectionService:HasTag(p19.entityInstance, "door-guardian") then
            GameAnimationUtil:playAnimation(p19.entityInstance, AnimationType.SPIDER_GUARD_DEATH)
            AudioManager:playAudio(GameSound.SPIDER_GUARD_DEATH, {
                volumeMultiplier = 1.5
            })
        end

        if CollectionService:HasTag(p19.entityInstance, "WoodBox") then
            AudioManager:playAudio(GameSound.LASER_PICKAXE_WOOD_BREAK_4, {
                volumeMultiplier = 1,
                rollOffMaxDistance = 110,
                rollOffMinDistance = 50,
                position = p19.cframe.Position
            })

            if p19.entityInstance.PrimaryPart then
                p19.entityInstance.PrimaryPart.Transparency = 1
                p19.entityInstance.PrimaryPart.CanCollide = false

                local Descendants = p19.entityInstance.PrimaryPart:GetDescendants()

                local function v22(p20) -- line: 398
                    if not p20:IsA("Part") then
                        return
                    end

                    p20:ApplyImpulse((Vector3.new(math.random(), math.random(), math.random())))
                end

                for v25, v26 in Descendants do
                    local _ = v25 - 1

                    if v26:IsA("Part") then
                        v26:ApplyImpulse((Vector3.new(math.random(), math.random(), math.random())))
                    end
                end
            end
        end
    end))
end

function self.onSceneShutdown(p21) -- line: 410
    -- upvalues: KnitClient (copy)
    p21.sceneMaid:DoCleaning()
    KnitClient.Controllers.TreasureChestController:cleanUp()
end

function self.setupAudioAmbience(p22) -- line: 414
    -- upvalues: AudioManager (copy), KnitClient2 (copy), SoundService (copy), GameSound (copy)
    local AmbientReverb = SoundService.AmbientReverb

    SoundService.AmbientReverb = Enum.ReverbType.Cave
    p22.sceneMaid:GiveTask(function() -- line: 417
        -- upvalues: AmbientReverb (copy), SoundService (copy)
        SoundService.AmbientReverb = AmbientReverb
    end)

    local v29 = AudioManager:playAudioPlayer(GameSound.CAVE_AMBIENCE, {
        volumeMultiplier = 1.3,
        looped = true
    })

    p22.sceneMaid:GiveTask(function() -- line: 425
        -- upvalues: v29 (copy)
        v29:Stop()
        v29:Destroy()
    end)
    KnitClient2.Controllers.FootstepsController.footstepModifier:addModifier({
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
    })
end

function self.setUpDoorPrompt(p23) -- line: 437
    -- upvalues: DeviceUtil (copy), KnitClient2 (copy), CollectionService (copy), InventoryUtil (copy), ItemType (copy), default3 (copy)
    local Door = CollectionService:GetTagged("Door")

    if #Door == 0 then
        return nil
    end

    local v30 = Door[1]

    if v30:IsA("Part") then
        p23.door = v30
    end

    local Folder = v30:FindFirstChildOfClass("Folder")
    local t10 = {}

    if Folder ~= nil then
        for v31, child in (Folder:GetChildren()) do
            local _ = v31 - 1

            if child:IsA("MeshPart") then
                table.insert(t10, child)
            end
        end
    end

    local n1 = 0

    v30:GetAttributeChangedSignal("CrystalCount"):Connect(function() -- line: 462
        -- upvalues: v30 (copy), t10 (copy), n1 (ref)
        local CrystalCount = v30:GetAttribute("CrystalCount")
        local v34 = math.floor(math.max(0, 100 - CrystalCount) / 5.555555555555555)

        while v34 < #t10 and (#t10 ~= 1 or not (CrystalCount < 100)) do
            local v35 = #t10
            local v36 = t10[v35]

            t10[v35] = nil

            if v36 then
                v36.Material = Enum.Material.Neon
                v36.Transparency = 0
            end
        end

        n1 = CrystalCount
    end)
    KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        ActionText = "Put in Crystals",
        RequiresLineOfSight = false,
        MaxActivationDistance = 20,
        Parent = v30,
        ClickablePrompt = DeviceUtil.isMobileControls()
    }).Triggered:Connect(function(p24) -- line: 490
        -- upvalues: InventoryUtil (copy), ItemType (copy), default3 (copy)
        if not InventoryUtil.hasEnough(p24, ItemType.CRYSTAL_ORE, 1) then
            return nil
        end

        default3.Client:Get("TurnInCrystalRequest"):CallServer()
    end)
end

function self.rockFallAnimation(_, p26, p27) -- line: 497
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), TweenService (copy), GameSound (copy)
    local v37 = p26.Position - p27

    TweenService:Create(p26, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
        CFrame = p26.CFrame - v37
    }):Play()
    AudioManager:createAudioPlayer(GameSound.ROCK_CRUMBLE_1, {
        rollOffMinDistance = 110,
        rollOffMaxDistance = 220,
        volume = 2,
        play = true,
        parent = p26
    })
    task.delay(0.3, function() -- line: 511
        -- upvalues: p27 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.JUGGERNAUT_GROUND_SMASH, {
            volumeMultiplier = 1,
            rollOffMaxDistance = 220,
            rollOffMinDistance = 110,
            position = p27
        })
    end)

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if Character and (p27 - Character).Magnitude < 25 then
        task.delay(0.4, function() -- line: 528
            -- upvalues: p27 (copy), KnitClient (copy)
            KnitClient.Controllers.ScreenShakeController:shake(p27, Vector3.new(0, -1, 0), {
                magnitude = 1,
                cycles = 4,
                duration = 0.3
            })
        end)
    end
end

function self.rockShakeAnimation(_, p29) -- line: 537
    -- upvalues: ReplicatedStorage (copy), TweenService (copy), Workspace (copy)
    local Position = p29.Position
    local HP = p29:GetAttribute("HP")
    local n2 = 0
    local v39 = Vector3.new(math.random(), 0, math.random())
    local n3 = 1
    local clone = ReplicatedStorage.Assets.Effects.FallingRockEffect:Clone()

    clone:PivotTo(p29.CFrame)
    clone.Parent = Workspace

    local Children = clone:GetChildren()

    local function v40(p30) -- line: 547
        if p30:IsA("Part") or p30:IsA("WedgePart") then
            p30.Anchored = false
        end
    end

    for v41, v42 in Children do
        local _ = v41 - 1

        if v42:IsA("Part") or v42:IsA("WedgePart") then
            v42.Anchored = false
        end
    end

    task.delay(2, function() -- line: 555
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
    task.spawn(function() -- line: 558
        -- upvalues: p29 (copy), Position (copy), HP (copy), n2 (ref), v39 (copy), n3 (ref), TweenService (copy)
        while n2 < 4 and p29:GetAttribute("HP") == HP do
            TweenService:Create(p29, TweenInfo.new(0.1), {
                Position = Position + v39 * n3
            }):Play()
            n3 *= -0.8
            task.wait(0.15)
            n2 += 1
        end

        TweenService:Create(p29, TweenInfo.new(0.2), {
            Position = Position
        }):Play()
    end)
end

function self.rangeAttackAnimation(_, p32, p33) -- line: 581
    -- upvalues: AnimationUtil (copy), AudioManager (copy), InQuad (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local PrimaryPart = p32.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    local PrimaryPart2 = p33.PrimaryPart

    if PrimaryPart2 ~= nil then
        PrimaryPart2 = PrimaryPart2.Position
    end

    local spider_web_lasso = ReplicatedStorage.Assets.Effects.spider_web_lasso

    AnimationUtil:playAnimation(p32, GameAnimationUtil:getAssetId(AnimationType.SPIDER_GUARD_SHOOT))
    AudioManager:playAudio(GameSound.SPITTER_SPIDER_SHOOT, {
        volumeMultiplier = 1,
        rollOffMaxDistance = 220,
        rollOffMinDistance = 110,
        position = PrimaryPart
    })

    if not (spider_web_lasso and PrimaryPart and PrimaryPart2) then
        return
    end

    local Unit = (PrimaryPart2 - PrimaryPart).Unit
    local v45 = PrimaryPart + Unit * 6
    local v46 = PrimaryPart2 - Unit * 6
    local clone = spider_web_lasso:Clone()

    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(v45, v46))
    default2(0.2, InQuad, function(p34) -- line: 610
        -- upvalues: clone (copy)
        clone:PivotTo(p34)
    end, clone.PrimaryPart.CFrame, CFrame.new(v46, PrimaryPart2))
    AudioManager:playAudio(GameSound.SPITTER_SPIDER_WEB_IMPACT, {
        volumeMultiplier = 1,
        rollOffMaxDistance = 220,
        rollOffMinDistance = 110,
        position = PrimaryPart
    })
    task.delay(0.2, function() -- line: 619
        -- upvalues: p32 (copy), p33 (copy), v45 (copy), clone (copy), AnimationUtil (copy), make (copy), AnimationType (copy), GameAnimationUtil (copy)
        clone.PrimaryPart.Anchored = false

        local PrimaryPart = p33.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart then
            return nil
        end

        clone:PivotTo(CFrame.new(PrimaryPart, v45) * CFrame.Angles(0, 3.141592653589793, 0))
        make("WeldConstraint", {
            Part0 = clone.PrimaryPart,
            Part1 = p33.PrimaryPart,
            Parent = clone
        })
        task.delay(1, function() -- line: 638
            -- upvalues: p32 (copy), clone (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
            AnimationUtil:playAnimation(p32, GameAnimationUtil:getAssetId(AnimationType.SPIDER_GUARD_PULL))
            clone:Destroy()
        end)
    end)
end

function self.gateOpenCutScene(p35) -- line: 645
    -- upvalues: AudioManager (copy), InQuad (copy), TweenService (copy), Workspace (copy), default2 (copy), FadeUtil (copy), GameSound (copy)
    local door = p35.door

    if door ~= nil then
        door = door:WaitForChild("CameraPosition", 3)
    end

    local door2 = p35.door

    if door2 ~= nil then
        door2 = door2:WaitForChild("Main", 3)
    end

    if not door or not door2 then
        return nil
    end

    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local CameraType, _ = CurrentCamera.CameraType, CurrentCamera.CFrame

    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    TweenService:Create(CurrentCamera, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        CFrame = CFrame.lookAt(door.Position, door2.Position)
    }):Play()
    task.delay(5, function() -- line: 673
        -- upvalues: CurrentCamera (copy), CameraType (copy), FadeUtil (copy)
        FadeUtil:fade(0.5, 1, 0.5)
        task.delay(3, function() -- line: 675
            -- upvalues: CurrentCamera (copy), CameraType (copy)
            CurrentCamera.CameraType = CameraType
        end)
    end)
    task.delay(2, function() -- line: 679
        -- upvalues: p35 (copy), AudioManager (copy), InQuad (copy), default2 (copy), GameSound (copy)
        local v47 = AudioManager:playAudio(GameSound.ROCK_RUMBLE, {
            fadeOutTime = 2
        }):getAudioPlayer()

        if v47 then
            task.delay(1, function() -- line: 684
                -- upvalues: v47 (copy), InQuad (copy), default2 (copy)
                default2(2, InQuad, function(p36) -- line: 685
                    -- upvalues: v47 (copy)
                    v47.Volume = p36
                end, v47.Volume, 0)
            end)
        end

        local door = p35.door

        if door ~= nil then
            door = door:WaitForChild("LeftSide", 5)
        end

        local door2 = p35.door

        if door2 ~= nil then
            door2 = door2:WaitForChild("RightSide", 5)
        end

        local door3 = p35.door

        if door3 ~= nil then
            door3 = door3:WaitForChild("LeftSideOpenPosition", 5)
        end

        local door4 = p35.door

        if door4 ~= nil then
            door4 = door4:WaitForChild("RightSideOpenPosition", 5)
        end

        if not (door and door2 and door3 and door4) then
            return
        end

        default2(2, InQuad, function(p37) -- line: 711
            -- upvalues: door (ref)
            door:PivotTo(p37)
        end, door.CFrame, door3.CFrame)
        default2(2, InQuad, function(p38) -- line: 714
            -- upvalues: door2 (ref)
            door2:PivotTo(p38)
        end, door2.CFrame, door4.CFrame)
    end)
end

KnitClient.CreateController(self.new())

return nil
