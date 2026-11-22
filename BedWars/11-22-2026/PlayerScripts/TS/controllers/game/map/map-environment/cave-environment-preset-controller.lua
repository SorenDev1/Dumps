-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SoundService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").SoundService
local SkyboxId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "skybox", "skybox-util").SkyboxId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EnvironmentPreset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").EnvironmentPreset
local BaseEnvironmentPresetController = RuntimeLib.import(script, script.Parent, "base-environment-preset-controller").BaseEnvironmentPresetController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "CaveEnvironmentPresetController"
    end,
    __index = BaseEnvironmentPresetController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: SkyboxId (copy), GameSound (copy), EnvironmentPreset (copy), BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.constructor(p1, EnvironmentPreset.Cave, {
        ColorCorrectionEffect = {
            TintColor = Color3.fromRGB(247, 247, 255)
        },
        Lighting = {
            FogEnd = 2000,
            FogStart = 30,
            FogColor = Color3.fromRGB(255, 255, 255)
        }
    }, {
        {
            ambientSoundName = GameSound.CAVE_AMBIENCE
        }
    }, SkyboxId.Night)
    p1.Name = "CaveEnvironmentPresetController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.KnitStart(p2)
end

function self.onEnable(p3) -- line: 41
    -- upvalues: KnitClient (copy), SoundService (copy)
    p3.maid:GiveTask(KnitClient.Controllers.LightingController:getAtmosphereModifier():addModifier(10, {
        Density = 0,
        Glare = 0,
        Haze = 0
    }))

    local AmbientReverb = SoundService.AmbientReverb

    SoundService.AmbientReverb = Enum.ReverbType.Cave
    p3.maid:GiveTask(function() -- line: 49
        -- upvalues: AmbientReverb (copy), SoundService (copy)
        SoundService.AmbientReverb = AmbientReverb
    end)
end

function self.onIntensityChanged(_, _) -- line: 53
end

function self.onDynamicEventStarted(_) -- line: 55
end

function self.onDynamicEventEnded(_) -- line: 57
end

KnitClient.CreateController(self.new())

return nil
