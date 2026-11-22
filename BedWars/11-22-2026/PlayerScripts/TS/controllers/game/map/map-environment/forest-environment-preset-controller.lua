-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local SkyboxId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "skybox", "skybox-util").SkyboxId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EnvironmentPreset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").EnvironmentPreset
local BaseEnvironmentPresetController = RuntimeLib.import(script, script.Parent, "base-environment-preset-controller").BaseEnvironmentPresetController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "ForestEnvironmentPresetController"
    end,
    __index = BaseEnvironmentPresetController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: SkyboxId (copy), GameSound (copy), EnvironmentPreset (copy), BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.constructor(p1, EnvironmentPreset.Forest, {
        ColorCorrectionEffect = {
            TintColor = Color3.fromRGB(243, 255, 247)
        }
    }, {
        {
            ambientSoundName = GameSound.WIND_AMBIENCE
        }
    }, SkyboxId.Blue, {
        sounds = {
            {
                volumeMultiplier = 0.4,
                soundId = GameSound.LOBBY_MUSIC_FOREST
            }
        }
    })
    p1.Name = "ForestEnvironmentPresetController"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.KnitStart(p2)
end

function self.onEnable(p3) -- line: 42
    -- upvalues: AudioManager (copy), Workspace (copy), GameSound (copy)
    local v3 = AudioManager:playAudio(GameSound.FOREST_AMBIENCE, {
        looped = true,
        volumeMultiplier = 1.5,
        parent = Workspace
    })

    p3.maid:GiveTask(function() -- line: 49
        -- upvalues: v3 (copy)
        v3:Stop()
        v3:Destroy()
    end)
end

function self.onIntensityChanged(p4, p5) -- line: 54
    -- upvalues: KnitClient (copy)
    if not p4.weatherIntensityInitialized then
        KnitClient.Controllers.WindWeatherParticleController:enable(p5)
        p4.maid:GiveTask(function() -- line: 58
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.WindWeatherParticleController:disable()
        end)
    end

    KnitClient.Controllers.WindWeatherParticleController:setIntensity(p5)
end

function self.onDynamicEventStarted(_) -- line: 64
end

function self.onDynamicEventEnded(_) -- line: 66
end

KnitClient.CreateController(self.new())

return nil
