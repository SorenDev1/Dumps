-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local getProjectileTypeByEncoding = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "encoding", "projectile-type-encoding").getProjectileTypeByEncoding
local SnowballLauncherUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "snowball-launcher", "snowball-launcher-util").SnowballLauncherUtil
local MinigameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-meta").MinigameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local v1 = Color3.fromRGB(255, 215, 80)
local v2 = Color3.fromRGB(225, 30, 40)
local v3 = Color3.fromRGB(30, 190, 60)
local v4 = Color3.fromRGB(255, 255, 255)
local v5 = Color3.fromRGB(255, 240, 220)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "SnowballDodgeballMinigameController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 46
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 50
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "SnowballDodgeballMinigameController"
    p1.active = false
    p1.lastBurstTimes = setmetatable({}, {
        __mode = "k"
    })
    p1.powerUps = {}
end

function self.KnitStart(p2) -- line: 59
    -- upvalues: AudioCategory (copy), AudioManager (copy), CollectionService (copy), Players (copy), KnitController (copy), EntityDamageEventZap (copy), getProjectileTypeByEncoding (copy), SnowballLauncherUtil (copy), MinigameType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:WaitFor("MinigameStarted"):expect():Connect(function(p3) -- line: 61
        -- upvalues: p2 (copy), MinigameType (copy)
        p2.active = p3.minigame.type == MinigameType.SNOWBALL_DODGEBALL

        return p2.active
    end)
    default.Client:WaitFor("MinigameSelected"):expect():Connect(function(p4) -- line: 65
        -- upvalues: p2 (copy), MinigameType (copy)
        if p4.minigame.type == MinigameType.SNOWBALL_DODGEBALL then
            task.spawn(function() -- line: 67
                -- upvalues: p2 (copy)
                return p2:faceCameraAfterSpawn()
            end)
        end
    end)
    default.Client:WaitFor("MinigameEnded"):expect():Connect(function() -- line: 72
        -- upvalues: p2 (copy)
        p2.active = false

        return p2.active
    end)
    CollectionService:GetInstanceAddedSignal("SnowballDodgeballPowerUp"):Connect(function(p5) -- line: 76
        -- upvalues: p2 (copy)
        return p2:addPowerUp(p5)
    end)
    CollectionService:GetInstanceRemovedSignal("SnowballDodgeballPowerUp"):Connect(function(p6) -- line: 79
        -- upvalues: p2 (copy)
        return p2:removePowerUp(p6)
    end)

    for v8, v9 in (CollectionService:GetTagged("SnowballDodgeballPowerUp")) do
        local _ = v8 - 1

        p2:addPowerUp(v9)
    end

    EntityDamageEventZap.On(function(p7, _, _, _, p11, _, _, p14) -- line: 90
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), getProjectileTypeByEncoding (copy), SnowballLauncherUtil (copy), GameSound (copy)
        if not p2.active then
            return nil
        end

        local projectileData

        if p14 ~= nil then
            projectileData = p14.projectileData

            if projectileData ~= nil then
                projectileData = projectileData.projectileType
            end
        else
            projectileData = p14
        end

        if projectileData == nil then
            return nil
        end

        local v10 = getProjectileTypeByEncoding(projectileData)

        if not v10 or v10 ~= "snowball" and not SnowballLauncherUtil.isRelevantProjectile(v10) then
            return nil
        end

        p2:playHitBurst(p7)

        if p11 ~= nil and p11 == Players.LocalPlayer.Character then
            AudioManager:playAudio(GameSound.SNOWBALL_HIT, {
                volumeMultiplier = 0.6,
                category = AudioCategory.EFFECTS
            })
        end
    end)
end

function self.addPowerUp(p15, p16) -- line: 119
    -- upvalues: RunService (copy)
    if not p16:IsA("BasePart") or p15.powerUps[p16] ~= nil then
        return nil
    end

    p15.powerUps[p16] = p16.CFrame
    task.spawn(function() -- line: 134
        -- upvalues: p15 (copy), p16 (copy)
        return p15:addPowerUpEffects(p16:WaitForChild("Handle", 5) or p16)
    end)

    if p15.powerUpLoop == nil then
        p15.powerUpLoop = RunService.RenderStepped:Connect(function() -- line: 138
            -- upvalues: p15 (copy)
            local elapsed = os.clock()

            for v11, v12 in p15.powerUps do
                local v15 = Vector3.new(0, math.sin(elapsed * 3) * 0.4, 0)
                local v16 = CFrame.Angles(0, elapsed * 2, 0)

                v11.CFrame = (v12 + v15) * v16
            end
        end)
    end
end

function self.faceCameraAfterSpawn(_) -- line: 153
    -- upvalues: Players (copy), Workspace (copy)
    local v17 = os.clock() + 15

    while true do
        if os.clock() < v17 then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            local v18 = Workspace:FindFirstChild("SnowballDodgeballSchematic", true)

            if v18 ~= nil then
                v18 = v18:FindFirstChild("SchematicContainer")
            end

            local t6 = {}
            local n1 = 0

            for v19, v20 in { "PlatformA", "PlatformB" } do
                local _ = v19 - 1
                local v21

                if v18 ~= nil then
                    v21 = v18:FindFirstChild(v20)

                    if v21 ~= nil then
                        v21 = v21:FindFirstChild("SpawnPoints")
                    end
                else
                    v21 = v18
                end

                if v21 ~= nil then
                    n1 += 1
                    t6[n1] = v21
                end
            end

            local v22 = Character ~= nil

            if v22 then
                local Character2 = Character

                local function v23(p18) -- line: 191
                    -- upvalues: Character2 (copy)
                    for v24, child in (p18:GetChildren()) do
                        local _ = v24 - 1

                        if child:IsA("BasePart") and ((child.Position - Character2.Position) * Vector3.new(1, 0, 1)).Magnitude < 3 then
                            return true
                        end
                    end

                    return false
                end

                v22 = false

                for v25, v26 in t6 do
                    if v23(v26, v25 - 1, t6) then
                        v22 = true
                        break
                    end

                    v22 = false
                end
            end

            if not Character or not v22 then
                task.wait(0.1)
                continue
            end

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera then
                local LookVector = Character.CFrame.LookVector
                local Magnitude = (CurrentCamera.CFrame.Position - CurrentCamera.Focus.Position).Magnitude
                local _CFrame = CFrame
                local CharacterPosition = Character.Position
                local v27 = LookVector * Magnitude
                local v29 = Vector3.new(0, Magnitude * 0.3, 0)
                local v30 = CharacterPosition - v27 + v29
                local CharacterPosition2 = Character.Position
                local v31 = LookVector * 10

                CurrentCamera.CFrame = _CFrame.lookAt(v30, CharacterPosition2 + v31)
            end

            return nil
        end

        break
    end
end

function self.addPowerUpEffects(p19, p20) -- line: 248
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy)
    local Highlight = Instance.new("Highlight")

    Highlight.Adornee = p20
    Highlight.FillColor = v1
    Highlight.FillTransparency = 0.45
    Highlight.OutlineColor = v1
    Highlight.OutlineTransparency = 0.4
    Highlight.Parent = p20

    local PointLight = Instance.new("PointLight")

    PointLight.Color = v5
    PointLight.Brightness = 1.2
    PointLight.Range = 10
    PointLight.Parent = p20

    local function v32(p21) -- line: 265
        return NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.3, p21),
            NumberSequenceKeypoint.new(1, 1)
        })
    end

    local t7 = {
        { v2, 5, 0.3 },
        { v3, 3.5, 0.1 },
        { v4, 2, 0.6 }
    }

    local function v33(p22, p23) -- line: 269
        -- upvalues: p19 (copy), p20 (copy), v32 (copy)
        local v34 = p22[1]
        local v35 = p22[2]
        local v36 = p22[3]

        return p19:createPowerUpEmitter(p20, {
            color = v34,
            size = NumberSequence.new(v35),
            transparency = v32(p23 == 0 and 0.1 or 0),
            lightEmission = v36,
            lifetime = 1.6 - p23 * 0.3,
            rate = 3 + p23,
            rotationSpeed = 30 + p23 * 15
        })
    end

    for v37, v38 in t7 do
        v33(v38, v37 - 1, t7)
    end

    local t9 = {
        v4,
        v2,
        v3
    }

    local function v39(p24) -- line: 287
        -- upvalues: p19 (copy), p20 (copy), v4 (copy)
        local v40 = p19:createPowerUpEmitter(p20, {
            lifetime = 1.2,
            rate = 6,
            rotationSpeed = 0,
            color = p24,
            size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.7),
                NumberSequenceKeypoint.new(1, 0)
            }),
            transparency = NumberSequence.new(0),
            lightEmission = p24 == v4 and 1 or 0.2
        })

        v40.LockedToPart = false
        v40.Speed = NumberRange.new(1, 3)
        v40.SpreadAngle = Vector2.new(180, 180)
    end

    for v41, v42 in t9 do
        v39(v42, v41 - 1, t9)
    end
end

function self.createPowerUpEmitter(_, p26, p27) -- line: 305
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    ParticleEmitter.Color = ColorSequence.new(p27.color)
    ParticleEmitter.LightEmission = p27.lightEmission
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.Size = p27.size
    ParticleEmitter.Transparency = p27.transparency
    ParticleEmitter.Lifetime = NumberRange.new(p27.lifetime)
    ParticleEmitter.Rate = p27.rate
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.RotSpeed = NumberRange.new(-p27.rotationSpeed, p27.rotationSpeed)
    ParticleEmitter.Parent = p26

    return ParticleEmitter
end

function self.removePowerUp(p28, p29) -- line: 321
    if not p29:IsA("BasePart") then
        return nil
    end

    p28.powerUps[p29] = nil

    if next(p28.powerUps) ~= nil then
        return
    end

    local powerUpLoop = p28.powerUpLoop

    if powerUpLoop ~= nil then
        powerUpLoop:Disconnect()
    end

    p28.powerUpLoop = nil
end

function self.playHitBurst(p30, p31) -- line: 336
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local HumanoidRootPart = p31:FindFirstChild("HumanoidRootPart")
    local v43 = not HumanoidRootPart

    if not v43 then
        local elapsed = os.clock()
        local v44 = p30.lastBurstTimes[p31]

        if v44 == nil then
            v44 = 0
        end

        v43 = elapsed - v44 < 0.15
    end

    if v43 then
        return nil
    end

    p30.lastBurstTimes[p31] = os.clock()

    local clone = ReplicatedStorage.Assets.Effects.FrostedSnowballHit:Clone()

    clone.Anchored = true
    clone.CanQuery = false
    clone.Transparency = 1
    clone.CFrame = HumanoidRootPart.CFrame
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, p31, {
        destroyAfterSec = 2
    })
end

KnitClient.CreateController(self.new())

return nil
