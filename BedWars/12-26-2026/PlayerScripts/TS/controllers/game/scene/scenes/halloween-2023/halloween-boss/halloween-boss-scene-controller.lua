-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager, WatchCollectionTag = out.ColorUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, Workspace = services.CollectionService, services.ReplicatedStorage, services.Workspace
local ViewmodelMode = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "viewmodel", "viewmodel-mode").ViewmodelMode
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseSceneController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "base-scene-controller").BaseSceneController
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "HalloweenBossSceneController"
    end,
    __index = BaseSceneController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: Maid (copy), SceneKey (copy), BaseSceneController (copy)
    BaseSceneController.constructor(p1, SceneKey.HALLOWEEN_BOSS)
    p1.Name = "HalloweenBossSceneController"
    p1.sceneLightingMaid = Maid.new()
    p1.sceneLightingModifiers = {}
    p1.musicTracks = {}
    p1.cryptBossSetup = false
end

function self.KnitStart(p2) -- line: 49
    -- upvalues: BaseSceneController (copy)
    BaseSceneController.KnitStart(p2)
end

function self.onSceneLoadingScreenStart(_) -- line: 52
    -- upvalues: KnitClient (copy), AnimationType (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.HALLOWEEN_BOSS_SPAWN,
            AnimationType.HALLOWEEN_BOSS_IDLE,
            AnimationType.HALLOWEEN_BOSS_DEATH,
            AnimationType.WARLOCK_ENTER_SCENE,
            AnimationType.WARLOCK_CHARGE_UP,
            AnimationType.WARLOCK_FORWARD_CAST,
            AnimationType.WARLOCK_IDLE
        },
        sounds = {
            GameSound.DARK_BOLT_SHOOT,
            GameSound.MAGIC_CIRCLE_SPAWN,
            GameSound.MAGIC_CIRCLE_FLAME_ERUPT,
            GameSound.DEATH_FINAL,
            GameSound.WEREWOLF_HEARTBEAT,
            GameSound.NEW_EMERALD_PICKUP,
            GameSound.EMERALD_GENERATOR_AURA,
            GameSound.GHOST_VACUUM_CATCH,
            GameSound.HALLOWEEN_BOSS_SPAWN
        }
    })
end

function self.onSceneStart(p4) -- line: 58
    -- upvalues: BedWarsAudioBuses (copy), default (copy), ColorUtil (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), ViewmodelMode (copy), EntityDamageEventZap (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), MonsterType (copy), GameSound (copy)
    local clone

    EntityDamageEventZap.On(function(p5, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 60
        -- upvalues: clone (ref), MonsterType (copy)
        local v3 = clone

        if v3 then
            local v4 = clone

            if v4 ~= nil then
                v4 = v4.Name
            end

            v3 = v4 == p5.Name
        end

        if v3 or p5:GetAttribute("MonsterType") ~= MonsterType.HALLOWEEN_BOSS then
            return nil
        end

        clone = p5:Clone()
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p19) -- line: 78
        -- upvalues: clone (ref), AudioManager (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), MonsterType (copy), GameSound (copy)
        if p19.entityInstance:GetAttribute("MonsterType") ~= MonsterType.HALLOWEEN_BOSS or not clone then
            return nil
        end

        clone.Parent = Workspace

        local PrimaryPartCFrame = clone:GetPrimaryPartCFrame()
        local entityInstance = p19.entityInstance
        local WarlockBoss = CollectionService:HasTag(entityInstance, "WarlockBoss")

        if CollectionService:HasTag(entityInstance, "CryptBoss") then
            AudioManager:playAudio(GameSound.DEATH_FINAL, {
                volumeMultiplier = 5
            })

            local v5 = AudioManager:playAudio(GameSound.WEREWOLF_HEARTBEAT, {
                volumeMultiplier = 5,
                looped = true
            })

            task.delay(5, function() -- line: 99
                -- upvalues: v5 (copy)
                if v5 ~= nil then
                    v5:Destroy()
                end
            end)
        end

        local Humanoid = clone:FindFirstChild("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid:FindFirstChild("Animator")
        end

        if not Humanoid then
            return
        end

        GameAnimationUtil:playAnimation(Humanoid, AnimationType.HALLOWEEN_BOSS_IDLE, {
            fadeInTime = 0.02
        })

        local v6 = GameAnimationUtil:playAnimation(Humanoid, AnimationType.HALLOWEEN_BOSS_DEATH)

        if v6 ~= nil then
            v6.Stopped:Connect(function() -- line: 118
                -- upvalues: PrimaryPartCFrame (copy), WarlockBoss (copy), clone (ref), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
                local clone2 = clone

                if clone2 ~= nil then
                    clone2:Destroy()
                end

                if not WarlockBoss then
                    return
                end

                local Children = ReplicatedStorage.Assets.Misc.CryptRewards:GetChildren()
                local n1 = 0
                local n2 = 0

                for _, v7 in Children do
                    if v7:IsA("BasePart") then
                        local clone = v7:Clone()

                        clone.Position = PrimaryPartCFrame.Position
                        clone.Parent = Workspace
                        clone.Velocity = Vector3.new(math.cos(n1) * 55, 55, math.sin(n1) * 55)
                        n1 += 6.283185307179586 / #Children
                        AudioManager:playAudio(GameSound.NEW_EMERALD_PICKUP, {
                            playbackSpeedMultiplier = 1.1 - n2 * 0.1
                        })
                        n2 += 1
                        AudioManager:playAudio(GameSound.EMERALD_GENERATOR_AURA, {
                            rollOffMaxDistance = 120,
                            rollOffMinDistance = 30,
                            volumeMultiplier = 1.5,
                            parent = clone
                        })
                        task.wait(0.15)
                    end
                end

                task.wait(0.1)
                AudioManager:playAudio(GameSound.GHOST_VACUUM_CATCH, {
                    playbackSpeedMultiplier = 1.1 - n2 * 0.1
                })

                local clone3 = ReplicatedStorage.Assets.Misc.CryptRewards:FindFirstChildWhichIsA("Model"):Clone()

                clone3.Parent = Workspace
                clone3:PivotTo(PrimaryPartCFrame)
                clone3.PrimaryPart.Velocity = Vector3.new(0, 55, 0)
            end)
        end
    end)
    KnitClient.Controllers.ViewmodelController:setViewModelMode(ViewmodelMode.SHOW_ARMS)

    local v10 = AudioManager:playAudioPlayer(GameSound.HALLOWEEN_BOSS_AMBIENT_LOOP, {
        fadeInTime = 10,
        looped = true,
        volumeMultiplier = 0.7
    })

    if v10 then
        table.insert(p4.musicTracks, v10)
    end

    task.delay(10, function() -- line: 171
        -- upvalues: p4 (copy), BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy)
        local v11 = AudioManager:playAudioPlayer(GameSound.HALLOWEEN_2022_BOSS_MUSIC, {
            fadeInTime = 6,
            looped = true,
            bus = BedWarsAudioBuses.MATCH_MUSIC
        })

        if v11 then
            table.insert(p4.musicTracks, v11)
        end
    end)
    p4:setupSceneLighting()
    WatchCollectionTag("CryptBoss", function(p20) -- line: 182
        -- upvalues: p4 (copy), default (copy), ColorUtil (copy), AudioManager (copy), KnitClient (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
        if p4.cryptBossSetup then
            return nil
        end

        p4.cryptBossSetup = true
        task.delay(1.5, function() -- line: 187
            -- upvalues: p20 (copy), ColorUtil (copy), KnitClient (copy), EntityUtil (copy)
            local v12 = EntityUtil:getEntity(p20)

            if v12 then
                KnitClient.Controllers.BossBarController:mountEntityBossBar(v12, {
                    DisplayName = "CRYPT",
                    Gradient = ColorSequence.new(ColorUtil.hexColor(62207), ColorUtil.hexColor(4456334))
                })
            end
        end)

        local HALLOWEEN_BOSS_SPAWN = GameSound.HALLOWEEN_BOSS_SPAWN
        local BasePart = p20:FindFirstChildWhichIsA("BasePart")

        if BasePart ~= nil then
            BasePart = BasePart.Position
        end

        local t4 = {
            position = BasePart,
            rollOffMaxDistance = 400
        }

        t4.rollOffMinDistance = 60
        AudioManager:playAudio(HALLOWEEN_BOSS_SPAWN, t4)

        local v13 = p20:WaitForChild("Humanoid", 5)

        if not v13 then
            default.Warn("HalloweenBossSceneController: \"Humanoid\" did not appear under " .. p20:GetFullName())

            return nil
        end

        local v14 = v13:WaitForChild("Animator", 5)

        if v14 then
            local v15 = GameAnimationUtil:playAnimation(v14, AnimationType.HALLOWEEN_BOSS_IDLE, {
                looped = true
            })

            if v15 then
                v15.Priority = Enum.AnimationPriority.Idle
            end

            GameAnimationUtil:playAnimation(v14, AnimationType.HALLOWEEN_BOSS_SPAWN)
            p20.Destroying:Once(function() -- line: 225
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.BossBarController:unmountBar()
            end)

            return
        end

        default.Warn("HalloweenBossSceneController: \"Animator\" did not appear under " .. v13:GetFullName())

        return nil
    end)
    WatchCollectionTag("WarlockBoss", function(p21) -- line: 229
        -- upvalues: default (copy), ColorUtil (copy), AudioManager (copy), KnitClient (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
        task.delay(1.5, function() -- line: 230
            -- upvalues: p21 (copy), ColorUtil (copy), KnitClient (copy), EntityUtil (copy)
            local v16 = EntityUtil:getEntity(p21)

            if v16 then
                KnitClient.Controllers.BossBarController:mountEntityBossBar(v16, {
                    DisplayName = "ELDRIC",
                    Gradient = ColorSequence.new(ColorUtil.hexColor(62207), ColorUtil.hexColor(4456334))
                })
            end
        end)

        local HALLOWEEN_BOSS_SPAWN = GameSound.HALLOWEEN_BOSS_SPAWN
        local BasePart = p21:FindFirstChildWhichIsA("BasePart")

        if BasePart ~= nil then
            BasePart = BasePart.Position
        end

        local t5 = {
            position = BasePart,
            rollOffMaxDistance = 400
        }

        t5.rollOffMinDistance = 60
        AudioManager:playAudio(HALLOWEEN_BOSS_SPAWN, t5)

        local v17 = p21:WaitForChild("Humanoid", 5)

        if not v17 then
            default.Warn("HalloweenBossSceneController: \"Humanoid\" did not appear under " .. p21:GetFullName())

            return nil
        end

        local v18 = v17:WaitForChild("Animator", 5)

        if v18 then
            local v19 = GameAnimationUtil:playAnimation(v18, AnimationType.WARLOCK_IDLE, {
                looped = true
            })

            if v19 then
                v19.Priority = Enum.AnimationPriority.Idle
            end

            GameAnimationUtil:playAnimation(v18, AnimationType.WARLOCK_ENTER_SCENE)

            return
        end

        default.Warn("HalloweenBossSceneController: \"Animator\" did not appear under " .. v17:GetFullName())

        return nil
    end)
end

function self.onSceneShutdown(p22) -- line: 270
    p22.sceneLightingMaid:DoCleaning()
end

function self.setupSceneLighting(p23) -- line: 273
    -- upvalues: KnitClient (copy), images (copy)
    p23.sceneLightingModifiers = {
        KnitClient.Controllers.LightingController.lightingModifier:addModifier(20, {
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
        }),
        KnitClient.Controllers.LightingController.atmosphereModifier:addModifier(20, {
            Density = 0.365,
            Offset = 0.284,
            Glare = 5.85,
            Haze = 0.75,
            Color = Color3.fromRGB(141, 141, 199),
            Decay = Color3.fromRGB(76, 82, 136)
        }),
        KnitClient.Controllers.LightingController.skyModifier:addModifier(20, {
            CelestialBodiesShown = true,
            MoonAngularSize = 11,
            MoonTextureId = "rbxasset://sky/moon.jpg",
            StarCount = 3000,
            SunAngularSize = 21,
            SunTextureId = "rbxasset://sky/sun.jpg",
            SkyboxBk = images.environments.skyboxes.skybox_bk_3,
            SkyboxDn = images.environments.skyboxes.skybox_dn_3,
            SkyboxFt = images.environments.skyboxes.skybox_ft_2,
            SkyboxLf = images.environments.skyboxes.skybox_lf_2,
            SkyboxRt = images.environments.skyboxes.skybox_rt_2,
            SkyboxUp = images.environments.skyboxes.skybox_up_4
        }),
        KnitClient.Controllers.LightingController.colorCorrectionModifier:addModifier(20, {
            Brightness = 0.05,
            Contrast = 0.01,
            Saturation = 0.2,
            TintColor = Color3.fromRGB(255, 255, 255)
        })
    }

    for v20, v21 in p23.sceneLightingModifiers do
        local _ = v20 - 1

        p23.sceneLightingMaid:GiveTask(v21)
    end

    p23.sceneLightingMaid:GiveTask(function() -- line: 321
        -- upvalues: p23 (copy)
        p23.sceneLightingModifiers = {}
    end)
end

function self.disableMusic(p24) -- line: 325
    -- upvalues: AudioManager (copy)
    for _, v22 in p24.musicTracks do
        AudioManager:tweenAudioVolume(v22, 0, 1.5)
    end
end

KnitClient.CreateController(self.new())

return nil
