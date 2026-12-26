-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Controllers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src", "Knit", "KnitClient").Controllers
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, Linear = v1.InQuad, v1.Linear
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, ReplicatedStorage, Workspace = services.Lighting, services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "LightningMechanicController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: KnitController (copy), GameSound (copy)
    KnitController.constructor(p1)
    p1.Name = "LightningMechanicController"
    p1.staticSounds = {
        GameSound.LIGHTNING_STATIC_1,
        GameSound.LIGHTNING_STATIC_2,
        GameSound.LIGHTNING_STATIC_3,
        GameSound.LIGHTNING_STATIC_4,
        GameSound.LIGHTNING_STATIC_5,
        GameSound.LIGHTNING_STATIC_6
    }
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Controllers (copy), InQuad (copy), Linear (copy), make (copy), Lighting (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), QueueType (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    task.spawn(function() -- line: 46
        -- upvalues: p2 (copy), KnitClient (copy), KnitClient2 (copy), QueueType (copy), GameSound (copy)
        local v4, v5 = KnitClient2.Controllers.MatchController:getQueueTypeAsync():await()

        if v4 and (v5 == QueueType.BEDWARS_DISASTERS_20v20 or v5 == QueueType.BEDWARS_DISASTERS_TO4) then
            KnitClient.Controllers.PreloadController:runPreload({
                sounds = {
                    GameSound.LIGHTNING_STRIKE_1,
                    GameSound.LIGHTNING_STRIKE_2,
                    GameSound.LIGHTNING_STATIC_1,
                    GameSound.LIGHTNING_STATIC_2,
                    GameSound.LIGHTNING_STATIC_3,
                    GameSound.LIGHTNING_STATIC_4,
                    GameSound.LIGHTNING_STATIC_5,
                    GameSound.LIGHTNING_STATIC_6,
                    GameSound.LIGHTNING_THUNDER_STORM_LOOP
                }
            })
            p2.initialAtmosphereColor = KnitClient2.Controllers.LightingController:getAtmosphere().Color
        end
    end)
    default2.Client:Get("LightningMechanic_StormStarted"):Connect(function() -- line: 61
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient2 (copy), Linear (copy), make (copy), Lighting (copy), default (copy), GameSound (copy)
        p2.stormLoopAudioPlayback = AudioManager:playAudio(GameSound.LIGHTNING_THUNDER_STORM_LOOP, {
            looped = true,
            volumeMultiplier = 2.5
        })

        local Color = KnitClient2.Controllers.LightingController:getAtmosphere().Color

        if not p2.currentAtmosphereModifier then
            p2.currentAtmosphereModifier = KnitClient2.Controllers.LightingController:getAtmosphereModifier():addModifier(30, {
                Density = 0,
                Haze = 0,
                Color = Color
            })
        end

        if p2.colorCorrectionEffect then
            p2.colorCorrectionEffect:Destroy()
            p2.colorCorrectionEffect = nil
        end

        if not p2.colorCorrectionEffect then
            p2.colorCorrectionEffect = make("ColorCorrectionEffect", {
                Name = "LightningMechanicColorCorrectionEffect",
                Saturation = 0,
                Enabled = true,
                TintColor = Color3.fromRGB(255, 255, 255),
                Parent = Lighting
            })
        end

        if p2.currentAtmosphereTween then
            p2.currentAtmosphereTween:Cancel()
        end

        p2.currentAtmosphereTween = default(3, Linear, function(p3) -- line: 95
            -- upvalues: Color (copy), p2 (copy)
            local currentAtmosphereModifier = p2.currentAtmosphereModifier
            local t4 = {}

            for v7, v8 in p2.currentAtmosphereModifier:getProperties() do
                t4[v7] = v8
            end

            t4.Color = Color:Lerp(Color3.fromRGB(8, 0, 59), p3)
            t4.Density = 0.3 * p3
            t4.Haze = 2.25 * p3
            currentAtmosphereModifier:setProperties(t4)
            p2.colorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(145, 135, 191), p3)
        end, 0, 1)
    end)
    default2.Client:Get("LightningMechanic_StormEnded"):Connect(function() -- line: 108
        -- upvalues: p2 (copy), AudioManager (copy), InQuad (copy), default (copy)
        if p2.stormLoopAudioPlayback then
            task.spawn(function() -- line: 111
                -- upvalues: p2 (copy), AudioManager (copy)
                AudioManager:tweenAudioVolume(p2.stormLoopAudioPlayback, 0, 3)
                task.wait(3.1)

                if p2.stormLoopAudioPlayback then
                    p2.stormLoopAudioPlayback:Stop()
                    p2.stormLoopAudioPlayback:Destroy()
                end
            end)
        end

        if p2.currentAtmosphereModifier then
            if p2.currentAtmosphereTween then
                p2.currentAtmosphereTween:Cancel()
            end

            p2.currentAtmosphereTween = default(3, InQuad, function(p4) -- line: 124
                -- upvalues: p2 (copy)
                local currentAtmosphereModifier = p2.currentAtmosphereModifier
                local t5 = {}

                for v9, v10 in p2.currentAtmosphereModifier:getProperties() do
                    t5[v9] = v10
                end

                t5.Color = Color3.fromRGB(8, 0, 59):Lerp(p2.initialAtmosphereColor or Color3.fromRGB(255, 255, 255), p4)
                t5.Density = 0.3 - 0.3 * p4
                t5.Haze = 2.25 - 2.25 * p4
                currentAtmosphereModifier:setProperties(t5)
                p2.colorCorrectionEffect.TintColor = Color3.fromRGB(145, 135, 191):Lerp(Color3.fromRGB(255, 255, 255), p4)
            end, 0, 1)
        end
    end)
    default2.Client:Get("LightningMechanic_ShowStaticOnPlayers"):Connect(function(p5) -- line: 139
        -- upvalues: p2 (copy)
        for v11, v12 in p5.staticPlayers do
            local _ = v11 - 1

            p2:playStaticEffectForPlayer(v12)
        end
    end)
    default2.Client:Get("LightningMechanic_ShowLightningStrikeIndicator"):Connect(function(p6) -- line: 149
        -- upvalues: p2 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy)
        local clone = ReplicatedStorage.Assets.Effects.LightningMechanic_Indicator:Clone()

        clone.Parent = Workspace
        clone.Position = p6.position
        task.spawn(function() -- line: 153
            -- upvalues: p6 (copy), p2 (copy), AudioManager (copy)
            AudioManager:playAudio(p2:getRandomStaticSound(), {
                position = p6.position
            })
            task.wait(0.5)
            AudioManager:playAudio(p2:getRandomStaticSound(), {
                position = p6.position
            })
            task.wait(0.5)
            AudioManager:playAudio(p2:getRandomStaticSound(), {
                position = p6.position
            })
            task.wait(0.5)
            AudioManager:playAudio(p2:getRandomStaticSound(), {
                position = p6.position
            })
            task.wait(0.5)
            AudioManager:playAudio(p2:getRandomStaticSound(), {
                position = p6.position
            })
            task.wait(0.5)
            AudioManager:playAudio(p2:getRandomStaticSound(), {
                position = p6.position
            })
            task.wait(0.5)
            AudioManager:playAudio(p2:getRandomStaticSound(), {
                position = p6.position
            })
        end)
        task.delay(3, function() -- line: 182
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    default2.Client:Get("LightningMechanic_LightningStrike"):Connect(function(p7) -- line: 187
        -- upvalues: KnitClient2 (copy), Controllers (copy), Players (copy)
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer ~= nil then
            LocalPlayer = LocalPlayer.Character

            if LocalPlayer ~= nil then
                LocalPlayer = LocalPlayer.PrimaryPart

                if LocalPlayer ~= nil then
                    LocalPlayer = LocalPlayer.Position
                end
            end
        end

        local v13

        if LocalPlayer then
            v13 = (LocalPlayer - p7.position).Magnitude < 50

            if v13 then
                KnitClient2.Controllers.ScreenShakeController:shake(LocalPlayer, Vector3.new(0, -1, 0), {
                    magnitude = 0.5,
                    cycles = 3,
                    duration = 0.3,
                    zMagnitude = 0.2
                })
            end
        else
            v13 = false
        end

        Controllers.WizardLightningStrikeController:playLightningEffects(p7.position, v13)
    end)
end

function self.playStaticEffectForPlayer(p8, p9) -- line: 217
    -- upvalues: AudioManager (copy)
    local Character = p9.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v15 = p8:getOrCreateStaticShockParticlesParent(p9)

    if not v15 then
        return nil
    end

    local Children = v15:GetChildren()

    task.spawn(function() -- line: 233
        -- upvalues: Children (copy)
        local function v16(p10) -- line: 234
            if not p10:IsA("ParticleEmitter") then
                return nil
            end

            p10.Enabled = true
        end

        for v17, v18 in Children do
            local _ = v17 - 1

            if v18:IsA("ParticleEmitter") then
                v18.Enabled = true
            end
        end

        task.wait(0.2)

        local function v19(p11) -- line: 244
            if not p11:IsA("ParticleEmitter") then
                return nil
            end

            p11.Enabled = false
        end

        for v20, v21 in Children do
            local _ = v20 - 1

            if v21:IsA("ParticleEmitter") then
                v21.Enabled = false
            end
        end
    end)
    AudioManager:playAudio(p8:getRandomStaticSound(), {
        position = Character.Position
    })
end

function self.getOrCreateStaticShockParticlesParent(_, p13) -- line: 259
    -- upvalues: ReplicatedStorage (copy), WeldUtil (copy)
    local Character = p13.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local LightningMechanic_StaticParticles = Character:FindFirstChild("LightningMechanic_StaticParticles")

    if LightningMechanic_StaticParticles then
        return LightningMechanic_StaticParticles
    end

    local clone = ReplicatedStorage.Assets.Effects.LightningMechanic_StaticParticles:Clone()

    clone.Parent = Character
    clone.CFrame = Character.CFrame
    WeldUtil:weldParts(clone, Character)
end

function self.getRandomStaticSound(p14) -- line: 279
    return p14.staticSounds[math.random(0, #p14.staticSounds - 1) + 1]
end

KnitClient.CreateController(self.new())

return nil
