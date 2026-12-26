-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, MathExtras, AudioManager = out.AudioCategory, out.MathExtras, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SkyboxId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "skybox", "skybox-util").SkyboxId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EnvironmentPreset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").EnvironmentPreset
local BaseEnvironmentPresetController = RuntimeLib.import(script, script.Parent, "base-environment-preset-controller").BaseEnvironmentPresetController
local v1 = Color3.fromRGB(64, 64, 77)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "RainEnvironmentPresetController"
    end,
    __index = BaseEnvironmentPresetController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: SkyboxId (copy), GameSound (copy), EnvironmentPreset (copy), BaseEnvironmentPresetController (copy), v1 (copy)
    BaseEnvironmentPresetController.constructor(p1, EnvironmentPreset.Rain, {
        ColorCorrectionEffect = {
            TintColor = Color3.fromRGB(240, 237, 252)
        },
        Clouds = {
            Cover = 0.7,
            Density = 0.4,
            Color = v1
        }
    }, {
        {
            ambientSoundName = GameSound.PIRATE_EVENT_RAIN_LOOP
        }
    }, SkyboxId.Night, {
        sounds = {
            {
                soundId = GameSound.PIRATE_EVENT_LOBBY_MUSIC
            }
        }
    })
    p1.Name = "RainEnvironmentPresetController"
    p1.originalLightingBrightness = 2
    p1.cachedClouds = nil
end

function self.KnitStart(p2) -- line: 57
    -- upvalues: BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.KnitStart(p2)
end

function self.onEnable(p3) -- line: 60
    -- upvalues: KnitClient (copy), default2 (copy), GameSound (copy)
    local mapMeta = p3.mapMeta

    if mapMeta ~= nil then
        mapMeta = mapMeta.defaultEnvironment

        if mapMeta ~= nil then
            mapMeta = mapMeta.rainSettings
        end
    end

    p3.rainSettings = mapMeta
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = { GameSound.PIRATE_EVENT_THUNDER }
    })

    local connection = default2.Client:Get("EnvironmentWeatherPlayLightningEffect"):Connect(function(p4) -- line: 74
        -- upvalues: p3 (copy)
        if not p3.enabled then
            return nil
        end

        p3:playLightningEffect(p4.intensity)
    end)

    p3.maid:GiveTask(function() -- line: 80
        -- upvalues: connection (copy)
        return connection:Disconnect()
    end)
    p3.originalLightingBrightness = KnitClient.Controllers.LightingController:getBaseBrightness()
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
end

function self.onIntensityChanged(p5, p6) -- line: 89
    -- upvalues: MathExtras (copy), KnitClient (copy), Linear (copy), default (copy)
    if not p5.weatherIntensityInitialized then
        KnitClient.Controllers.RainWeatherParticleController:enable(p6)
        p5.maid:GiveTask(function() -- line: 93
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.RainWeatherParticleController:disable()
        end)
    end

    KnitClient.Controllers.RainWeatherParticleController:setIntensity(p6)

    local v4 = p5:getClouds()

    if not v4 then
        return
    end

    local Cover = v4.Cover
    local v5 = MathExtras:lerp(0.7, 0.85, p6)
    local Density = v4.Density
    local v6 = MathExtras:lerp(0.4, 0.5, p6)

    default(6, Linear, function(p7) -- line: 106
        -- upvalues: v4 (copy), Cover (copy), v5 (copy), Density (copy), v6 (copy), MathExtras (copy)
        if v4 then
            v4.Cover = MathExtras:lerp(Cover, v5, p7)
            v4.Density = MathExtras:lerp(Density, v6, p7)
        end
    end, 0, 1):Play()
end

function self.playLightningEffect(p8, p9) -- line: 114
    -- upvalues: AudioCategory (copy), MathExtras (copy), AudioManager (copy), KnitClient (copy), Linear (copy), default (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.PIRATE_EVENT_THUNDER, {
        volumeMultiplier = MathExtras:lerp(0.4, 1, p9),
        category = AudioCategory.AMBIENCE
    })
    default(0.2, Linear, function(p10) -- line: 121
        -- upvalues: KnitClient (copy)
        return KnitClient.Controllers.LightingController:applyBrightnessOffset(p10)
    end, p8.originalLightingBrightness, 10):Play():Wait()
    default(0.2, Linear, function(p11) -- line: 124
        -- upvalues: KnitClient (copy)
        return KnitClient.Controllers.LightingController:applyBrightnessOffset(p11)
    end, 10, p8.originalLightingBrightness):Play():Wait()
    default(0.2, Linear, function(p12) -- line: 127
        -- upvalues: KnitClient (copy)
        return KnitClient.Controllers.LightingController:applyBrightnessOffset(p12)
    end, p8.originalLightingBrightness, 10):Play():Wait()
    default(1.5, Linear, function(p13) -- line: 130
        -- upvalues: KnitClient (copy)
        return KnitClient.Controllers.LightingController:applyBrightnessOffset(p13)
    end, 10, p8.originalLightingBrightness):Play():Wait()
end

function self.getClouds(p14) -- line: 134
    -- upvalues: Workspace (copy)
    local cachedClouds = p14.cachedClouds

    if cachedClouds then
        local cachedClouds2 = p14.cachedClouds

        if cachedClouds2 ~= nil then
            cachedClouds2 = cachedClouds2.Parent
        end

        cachedClouds = cachedClouds2 == Workspace.Terrain
    end

    if cachedClouds then
        return p14.cachedClouds
    end

    return Workspace.Terrain:FindFirstChildOfClass("Clouds")
end

function self.onDynamicEventStarted(_) -- line: 148
end

function self.onDynamicEventEnded(_) -- line: 150
end

KnitClient.CreateController(self.new())

return nil
