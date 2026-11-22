-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local SkyboxId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "skybox", "skybox-util").SkyboxId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EnvironmentPreset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").EnvironmentPreset
local BaseEnvironmentPresetController = RuntimeLib.import(script, script.Parent, "base-environment-preset-controller").BaseEnvironmentPresetController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "DesertEnvironmentPresetController"
    end,
    __index = BaseEnvironmentPresetController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: Maid (copy), SkyboxId (copy), GameSound (copy), EnvironmentPreset (copy), BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.constructor(p1, EnvironmentPreset.Desert, {
        ColorCorrectionEffect = {
            TintColor = Color3.fromRGB(255, 242, 230)
        }
    }, {
        {
            baseVolumeOverride = 7,
            ambientSoundName = GameSound.WIND_AMBIENCE
        }
    }, SkyboxId.Sunset, {
        sounds = {
            {
                soundId = GameSound.DESERT_ISLAND_MUSIC
            },
            {
                volumeMultiplier = 0.65,
                soundId = GameSound.DESERT_TRAILER_MUSIC
            },
            {
                soundId = GameSound.DESERT_BOSS_MUSIC
            }
        }
    })
    p1.Name = "DesertEnvironmentPresetController"
    p1.desertSandstormMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.KnitStart(p2)
end

function self.onEnable(p3) -- line: 51
    local mapMeta = p3.mapMeta

    if mapMeta ~= nil then
        mapMeta = mapMeta.defaultEnvironment

        if mapMeta ~= nil then
            mapMeta = mapMeta.desertSettings
        end
    end

    p3.sandstormSettings = mapMeta
end

function self.onDisable(p4) -- line: 62
    p4.desertSandstormMaid:DoCleaning()
end

function self.onIntensityChanged(p5, p6) -- line: 65
    -- upvalues: KnitClient (copy)
    if not p5.weatherIntensityInitialized then
        KnitClient.Controllers.SandstormWeatherParticleController:enable(p6)
        p5.maid:GiveTask(function() -- line: 69
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.SandstormWeatherParticleController:disable()
        end)
    end

    KnitClient.Controllers.SandstormWeatherParticleController:setIntensity(p6)
end

function self.onDynamicEventStarted(p7) -- line: 75
    -- upvalues: WatchCharacter (copy), Players (copy)
    local activationId = p7.activationId

    p7.desertSandstormMaid:DoCleaning()
    p7.desertSandstormMaid:GiveTask(p7:setDesertSandstormEnvironment(true))
    p7:applySpeedReduction()
    p7.dynamicWeatherEventMaid:GiveTask(WatchCharacter(function(p8, _) -- line: 80
        -- upvalues: p7 (copy), activationId (copy), Players (copy)
        if p8 == Players.LocalPlayer then
            task.delay(1, function() -- line: 82
                -- upvalues: p7 (copy), activationId (copy)
                if p7:isActivationActive(activationId) and p7.weatherEventIsActive then
                    p7:applySpeedReduction()
                end
            end)
        end
    end))
end

function self.onDynamicEventEnded(p10) -- line: 91
    p10.desertSandstormMaid:DoCleaning()
    p10.desertSandstormMaid:GiveTask(p10:setDesertSandstormEnvironment(false))
end

function self.applySpeedReduction(p11) -- line: 96
    -- upvalues: KnitClient (copy)
    local v3 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 0.8
    })

    p11.desertSandstormMaid:GiveTask(v3)
end

function self.setDesertSandstormEnvironment(p12, p13) -- line: 102
    -- upvalues: KnitClient (copy), Linear (copy), Maid (copy), default (copy)
    local v4 = Maid.new()
    local v5 = KnitClient.Controllers.LightingController:getAtmosphere()

    if v5 then
        if p13 then
            p12.lastAtmosphereDensity = v5.Density
        end

        local v6 = default(3, Linear, function(p14) -- line: 111
            -- upvalues: p12 (copy), p13 (copy), v5 (copy)
            local v7 = if p13 then p14 else 1 - p14
            local _math = math
            local lastAtmosphereDensity = p12.lastAtmosphereDensity

            if lastAtmosphereDensity == nil then
                lastAtmosphereDensity = 0
            end

            v5.Density = _math.lerp(lastAtmosphereDensity, 0.6, v7)
        end)

        v4:GiveTask(function() -- line: 120
            -- upvalues: v6 (copy)
            if v6.Running then
                v6:Cancel()
            end
        end)
    end

    return v4
end

KnitClient.CreateController(self.new())

return nil
