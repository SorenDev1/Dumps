-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, ReplicatedStorage, RunService = services.Lighting, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "HellFireController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: make (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HellFireController"
    p1.meteorsFolder = make("Folder", {
        Name = "Meteors",
        Parent = Workspace
    })
    p1.shardMap = {}
end

function self.KnitStart(p2) -- line: 58
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), InQuad (copy), Maid (copy), make (copy), Lighting (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), KnitController (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.METEOR_LOBBY_MUSIC,
            GameSound.EXPLODING_TANK_BLOCK_EXPLODE_1,
            GameSound.EXPLODING_TANK_BLOCK_EXPLODE_2,
            GameSound.EXPLODING_TANK_BLOCK_EXPLODE_3,
            GameSound.METEOR_HITS,
            GameSound.METEOR_LOOP
        }
    })
    default2.Client:Get("LobbyMeteorStart"):Connect(function(p3) -- line: 65
        -- upvalues: p2 (copy), KnitClient (copy), InQuad (copy), make (copy), Lighting (copy), default (copy), GameSound (copy)
        if p3.cleanUp then
            KnitClient.Controllers.BackgroundMusicController:stopMusic()
            KnitClient.Controllers.BackgroundMusicController:startMusic(GameSound.LOBBY_MUSIC)
            default(4, InQuad, function(p4) -- line: 69
                -- upvalues: p2 (copy)
                if p2.colorCorrectionEffect then
                    p2.colorCorrectionEffect.Brightness = -0.05 * p4
                    p2.colorCorrectionEffect.Contrast = 0.05 * p4
                    p2.colorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(255, 255, 255), p4)
                end

                if p2.atmosphereEffect then
                    p2.atmosphereEffect.Color = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(25, 0, 54), p4)
                    p2.atmosphereEffect.Decay = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(37, 12, 50), p4)
                    p2.atmosphereEffect.Glare = 1 * p4
                    p2.atmosphereEffect.Haze = 4.5 * p4
                end
            end, 1, 0)
        else
            KnitClient.Controllers.BackgroundMusicController:stopMusic()

            local v3 = KnitClient.Controllers.BackgroundMusicController:startMusic(GameSound.METEOR_LOBBY_MUSIC)

            if v3 then
                v3.track.Volume *= 0.5
            end

            p2.colorCorrectionEffect = make("ColorCorrectionEffect", {
                Parent = Lighting
            })
            p2.atmosphereEffect = Lighting:FindFirstChildWhichIsA("Atmosphere") or make("Atmosphere", {
                Parent = Lighting
            })
            default(5, InQuad, function(p5) -- line: 96
                -- upvalues: p2 (copy)
                if p2.colorCorrectionEffect then
                    p2.colorCorrectionEffect.Brightness = -0.05 * p5
                    p2.colorCorrectionEffect.Contrast = 0.05 * p5
                    p2.colorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(255, 143, 110), p5)
                end

                if p2.atmosphereEffect then
                    p2.atmosphereEffect.Color = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(25, 0, 54), p5)
                    p2.atmosphereEffect.Decay = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(37, 12, 50), p5)
                    p2.atmosphereEffect.Glare = p5
                    p2.atmosphereEffect.Haze = 4.5 * p5
                end
            end, 0, 1)
        end
    end)
    default2.Client:Get("MeteorShardDestroy"):Connect(function(p6) -- line: 132
        -- upvalues: p2 (copy)
        local v4 = p2.shardMap[p6.secret]

        if v4 ~= nil then
            v4:Destroy()
        end

        p2.shardMap[p6.secret] = nil
    end)
    default2.Client:GetNamespace("Disaster"):OnEvent("SpawnMeteor", function(p7, p8, p9, p10, p11, p12) -- line: 143
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local v5 = Random.new(p11)
        local v6 = Maid.new()
        local v7 = CFrame.new(p7) * CFrame.Angles(v5:NextNumber() * 3.141592653589793 * 2, v5:NextNumber() * 3.141592653589793 * 2, v5:NextNumber() * 3.141592653589793 * 2)
        local v8 = CFrame.new(p8)
        local clone = ReplicatedStorage.Assets.Effects.Meteor:Clone()

        clone:PivotTo(v7)
        clone.Parent = p2.meteorsFolder

        local v9 = make("Part", {
            Anchored = true,
            Name = "Meteor",
            Size = Vector3.new(4, 4, 4),
            CanCollide = false,
            CFrame = v7,
            Color = Color3.fromRGB(0, 0, 0),
            Material = Enum.Material.Rock,
            Parent = clone
        })

        if p12 then
            local v10 = AudioManager:createAudioPlayer(GameSound.METEOR_LOOP, {
                rollOffMinDistance = 20,
                rollOffMaxDistance = 60,
                volume = 0.5,
                play = false,
                category = AudioCategory.COSMETICS,
                parent = v9
            })

            task.delay(p10 - p9 - 3, function() -- line: 172
                -- upvalues: v10 (copy)
                v10:Play()
            end)
        end

        local v11 = v5:NextNumber(0.2, 0.5)
        local v12 = v5:NextNumber(0.2, 0.5)
        local v13 = v5:NextNumber(0.2, 0.5)
        local n1 = 0

        v6:GiveTask(RunService.Heartbeat:Connect(function(p13) -- line: 183
            -- upvalues: p8 (copy), p9 (copy), p10 (copy), v6 (copy), v7 (copy), v8 (copy), clone (copy), v9 (copy), v11 (copy), v12 (copy), v13 (copy), n1 (ref), Workspace (copy)
            n1 += p13

            local v14 = v7:Lerp(v8, (Workspace:GetServerTimeNow() - p9) / (p10 - p9))
            local v15 = CFrame.new(v14.Position, p8) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966)

            clone:PivotTo(v15)
            v9.CFrame = v15 * CFrame.Angles(n1 * 3.141592653589793 * 2 * v11, n1 * 3.141592653589793 * 2 * v12, n1 * 3.141592653589793 * 2 * v13)

            if Workspace:GetServerTimeNow() >= p10 then
                v6:DoCleaning()
            end
        end))
        v6:GiveTask(function() -- line: 198
            -- upvalues: p8 (copy), v8 (copy), clone (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            task.spawn(function() -- line: 199
                -- upvalues: p8 (copy), v8 (copy), clone (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                clone:Destroy()

                local v17 = if Workspace.CurrentCamera then (p8 - Workspace.CurrentCamera.CFrame.Position).Magnitude else 0
                local clone2 = ReplicatedStorage.Assets.Effects.MeteorHitEffect:Clone()

                clone2.CFrame = v8
                clone2.Parent = p2.meteorsFolder
                EffectUtil:playEffects({
                    clone2
                }, nil, {
                    destroyAfterSec = 3,
                    particleMultiplier = v17 > 200 and 0.2 or 1
                })
                AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
                    rollOffMaxDistance = 300,
                    position = p8,
                    category = AudioCategory.COSMETICS
                })
                AudioManager:playAudio(GameSound.CARROT_LAUNCHER_IMPACT, {
                    rollOffMaxDistance = 300,
                    position = p8,
                    category = AudioCategory.COSMETICS
                })
            end)
        end)
    end)
    default2.Client:Get("LargeMeteorSpawned"):Connect(function(p14) -- line: 228
        -- upvalues: p2 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
        local v18 = Random.new(p14.randomFloat)
        local v19 = Maid.new()

        AudioManager:playAudio(RandomUtil.fromList(GameSound.GUARDIAN_OF_DREAM_PERISH), {
            rollOffMinDistance = 1,
            rollOffMaxDistance = 200,
            position = p14.initialPosition,
            rollOffMode = Enum.RollOffMode.Linear,
            category = AudioCategory.COSMETICS
        })

        local v20 = CFrame.new(p14.initialPosition) * CFrame.Angles(v18:NextNumber() * 3.141592653589793 * 2, v18:NextNumber() * 3.141592653589793 * 2, v18:NextNumber() * 3.141592653589793 * 2)
        local MeteorSpawnPortal = ReplicatedStorage.Assets.Effects.MeteorSpawnPortal

        if p14.rarity >= 1 then
            MeteorSpawnPortal = ReplicatedStorage.Assets.Effects.CosmicMeteorPortal
        end

        local clone = MeteorSpawnPortal:Clone()

        clone.Parent = Workspace
        clone:PivotTo(CFrame.new(p14.initialPosition, p14.impactPosition) * CFrame.Angles(1.5707963267948966, 0, 0))

        local v21 = p14.spawnTime + 2

        task.delay(2, function() -- line: 252
            -- upvalues: p14 (copy), v18 (copy), v19 (copy), v20 (copy), clone (copy), v21 (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
            task.delay(1, function() -- line: 253
                -- upvalues: clone (copy)
                local Descendants = clone:GetDescendants()

                local function v22(p15) -- line: 255
                    if p15:IsA("ParticleEmitter") then
                        p15.Enabled = false
                    end
                end

                for v23, v24 in Descendants do
                    local _ = v23 - 1

                    if v24:IsA("ParticleEmitter") then
                        v24.Enabled = false
                    end
                end
            end)

            local v25 = CFrame.new(p14.impactPosition)
            local Meteor = ReplicatedStorage.Assets.Effects.Meteor

            if p14.rarity >= 1 then
                Meteor = ReplicatedStorage.Assets.Effects.RainbowMeteor
            end

            local clone2 = Meteor:Clone()

            clone2:PivotTo(v20)
            clone2.Parent = p2.meteorsFolder

            local BigFireMeteor = ReplicatedStorage.Assets.Effects.BigFireMeteor

            if p14.rarity >= 1 then
                BigFireMeteor = ReplicatedStorage.Assets.Effects.BigCosmicMeteor
            end

            local clone3 = BigFireMeteor:Clone()

            clone3:PivotTo(v20)
            clone3.Parent = clone2
            clone3.Anchored = true

            local Children = clone3:GetChildren()

            local function v26(p16) -- line: 281
                if p16:IsA("MeshPart") then
                    p16.CollisionGroup = "Players"
                end
            end

            for v27, v28 in Children do
                local _ = v27 - 1

                if v28:IsA("MeshPart") then
                    v28.CollisionGroup = "Players"
                end
            end

            p2.shardMap[p14.secret] = clone2

            local v29 = AudioManager:createAudioPlayer(GameSound.METEOR_LOOP, {
                rollOffMinDistance = 60,
                rollOffMaxDistance = 120,
                volume = 0.25,
                play = true,
                looping = true,
                category = AudioCategory.COSMETICS,
                parent = clone3
            })
            local v30 = v18:NextNumber(0.2, 0.5)
            local v31 = v18:NextNumber(0.2, 0.5)
            local v32 = v18:NextNumber(0.2, 0.5)
            local n2 = 0

            v19:GiveTask(RunService.Heartbeat:Connect(function(p17) -- line: 308
                -- upvalues: v25 (copy), clone2 (copy), clone3 (copy), v30 (copy), v31 (copy), v32 (copy), n2 (ref), p14 (copy), v19 (copy), v20 (copy), v21 (copy), Workspace (copy)
                n2 += p17

                local v33 = v20:Lerp(v25, (Workspace:GetServerTimeNow() - v21) / (p14.impactTime - v21))
                local v34 = CFrame.new(v33.Position, p14.impactPosition) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966)

                clone2:PivotTo(v34)
                clone3:PivotTo(v34 * CFrame.Angles(n2 * 3.141592653589793 * 2 * v30, n2 * 3.141592653589793 * 2 * v31, n2 * 3.141592653589793 * 2 * v32))

                if Workspace:GetServerTimeNow() >= p14.impactTime then
                    v19:DoCleaning()
                end
            end))
            v19:GiveTask(function() -- line: 324
                -- upvalues: v25 (copy), clone2 (copy), clone3 (copy), v29 (copy), p14 (copy), clone (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
                task.spawn(function() -- line: 325
                    -- upvalues: v25 (copy), clone2 (copy), clone3 (copy), v29 (copy), p14 (copy), clone (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
                    clone:Destroy()
                    v29:Destroy()

                    local v36 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
                        ActionText = "Open",
                        RequiresLineOfSight = false,
                        MaxActivationDistance = 12,
                        ClickablePrompt = true,
                        HoldDuration = 2,
                        Parent = clone3
                    })

                    v36.Triggered:Connect(function(p18) -- line: 337
                        -- upvalues: v36 (copy), clone2 (copy), clone3 (copy), p14 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), default2 (copy), GameSound (copy)
                        if p18 ~= Players.LocalPlayer then
                            return
                        end

                        default2.Client:Get("MeteorShardCollected"):SendToServer({
                            secret = p14.secret
                        })
                        AudioManager:playAudio(GameSound.MINER_STONE_BREAK, {
                            category = AudioCategory.COSMETICS
                        })
                        v36:Destroy()

                        local v37 = clone3:WaitForChild("welds", 1)

                        if v37 ~= nil then
                            v37:Destroy()
                        end

                        local v38 = clone3:WaitForChild("rewardParticles", 1)

                        if v38 ~= nil then
                            local Children = v38:GetChildren()

                            local function v39(p19) -- line: 353
                                if p19:IsA("ParticleEmitter") then
                                    p19.Enabled = true
                                end
                            end

                            for v40, v41 in Children do
                                local _ = v40 - 1

                                if v41:IsA("ParticleEmitter") then
                                    v41.Enabled = true
                                end
                            end
                        end

                        task.delay(1, function() -- line: 362
                            -- upvalues: clone2 (copy)
                            clone2:Destroy()
                        end)
                    end)
                    AudioManager:playAudio(GameSound.METEOR_HITS, {
                        rollOffMinDistance = 110,
                        rollOffMaxDistance = 220,
                        position = v25.Position,
                        category = AudioCategory.COSMETICS
                    })
                    KnitClient2.Controllers.ScreenShakeController:shake(v25.Position, Vector3.new(0, -1, 0), {
                        magnitude = 1,
                        cycles = 3,
                        duration = 0.5,
                        zMagnitude = 0.2
                    })

                    local clone4 = ReplicatedStorage.Assets.Effects.GroudCrack:Clone()

                    clone4.Parent = clone2
                    clone4.Position = p14.impactPosition + Vector3.new(0, -1, 0)

                    local v42 = if Workspace.CurrentCamera then (p14.impactPosition - Workspace.CurrentCamera.CFrame.Position).Magnitude else 0
                    local clone5 = ReplicatedStorage.Assets.Effects.MeteorHitEffect:Clone()

                    clone5.CFrame = v25
                    clone5.Parent = p2.meteorsFolder
                    EffectUtil:playEffects({
                        clone5
                    }, nil, {
                        destroyAfterSec = 3,
                        particleMultiplier = v42 > 200 and 0.2 or 1
                    })
                    task.delay(60, function() -- line: 398
                        -- upvalues: clone2 (copy)
                        clone2:Destroy()
                    end)
                end)
            end)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
