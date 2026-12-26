-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchPlayerCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "footstep-sounds")
local BlockFootstepSound, FootstepSounds = v1.BlockFootstepSound, v1.FootstepSounds
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EnvironmentPreset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").EnvironmentPreset
local WinterEnvironment = RuntimeLib.import(script, script.Parent.Parent, "lighting-environments", "winter-environment").WinterEnvironment
local BaseEnvironmentPresetController = RuntimeLib.import(script, script.Parent, "base-environment-preset-controller").BaseEnvironmentPresetController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "WinterEnvironmentPresetController"
    end,
    __index = BaseEnvironmentPresetController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: Maid (copy), GameSound (copy), EnvironmentPreset (copy), WinterEnvironment (copy), BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.constructor(p1, EnvironmentPreset.Winter, WinterEnvironment, {
        {
            ambientSoundName = GameSound.AMBIENCE_SNOW
        }
    }, nil, {
        sounds = {
            {
                volumeMultiplier = 0.4,
                soundId = GameSound.WINTER_EVENT_MINIGAME_MUSIC
            }
        }
    })
    p1.Name = "WinterEnvironmentPresetController"
    p1.winterBlizzardMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.KnitStart(p2)
end

function self.onEnable(p3) -- line: 49
    local mapMeta = p3.mapMeta

    if mapMeta ~= nil then
        mapMeta = mapMeta.defaultEnvironment

        if mapMeta ~= nil then
            mapMeta = mapMeta.winterSettings
        end
    end

    p3.winterSettings = mapMeta
end

function self.onDisable(p4) -- line: 60
    p4.winterBlizzardMaid:DoCleaning()
end

function self.onIntensityChanged(p5, p6) -- line: 63
    -- upvalues: KnitClient (copy)
    if not p5.weatherIntensityInitialized then
        KnitClient.Controllers.SnowWeatherParticleController:enable(p6)
        p5.maid:GiveTask(function() -- line: 67
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.SnowWeatherParticleController:disable()
        end)
    end

    KnitClient.Controllers.SnowWeatherParticleController:setIntensity(p6)
end

function self.onDynamicEventStarted(p7) -- line: 73
    p7.winterBlizzardMaid:DoCleaning()
    p7.winterBlizzardMaid:GiveTask(p7:setWinterBlizzardEnvironment(true))
    p7:setupFrostedFeet()
end

function self.onDynamicEventEnded(p8) -- line: 79
    p8.winterBlizzardMaid:DoCleaning()
    p8.winterBlizzardMaid:GiveTask(p8:setWinterBlizzardEnvironment(false))
end

function self.setWinterBlizzardEnvironment(p9, p10) -- line: 84
    -- upvalues: KnitClient (copy), Linear (copy), Maid (copy), default (copy)
    local v4 = Maid.new()
    local v5 = KnitClient.Controllers.LightingController:getAtmosphere()

    if v5 then
        if p10 then
            p9.lastAtmosphereDensity = v5.Density
        end

        local v6 = default(3, Linear, function(p11) -- line: 93
            -- upvalues: p9 (copy), p10 (copy), v5 (copy)
            local v7 = if p10 then p11 else 1 - p11
            local _math = math
            local lastAtmosphereDensity = p9.lastAtmosphereDensity

            if lastAtmosphereDensity == nil then
                lastAtmosphereDensity = 0
            end

            v5.Density = _math.lerp(lastAtmosphereDensity, 0.4, v7)
        end)

        v4:GiveTask(function() -- line: 102
            -- upvalues: v6 (copy)
            if v6.Running then
                v6:Cancel()
            end
        end)
    end

    return v4
end

function self.setupFrostedFeet(p12) -- line: 109
    -- upvalues: WatchPlayerCharacter (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), BlockFootstepSound (copy), FootstepSounds (copy), AccessoryUtil (copy), WeldUtil (copy)
    local v8 = FootstepSounds[BlockFootstepSound.ICE]

    if v8 then
        p12.winterBlizzardMaid:GiveTask(KnitClient.Controllers.FootstepsController.footstepModifier:addModifier({
            localVolumeMultiplier = 2,
            localFootstepFrequency = 0.13513513513513511,
            soundConfig = v8
        }))
    end

    for v9, player in (Players:GetPlayers()) do
        local _ = v9 - 1

        p12.winterBlizzardMaid:GiveTask(WatchPlayerCharacter(player, function(p13, p14) -- line: 121
            -- upvalues: p12 (copy), ReplicatedStorage (copy), AccessoryUtil (copy), WeldUtil (copy)
            task.defer(function() -- line: 122
                -- upvalues: p13 (copy), p14 (copy), p12 (copy), ReplicatedStorage (copy), AccessoryUtil (copy), WeldUtil (copy)
                local frost_boots = ReplicatedStorage.Assets.Armor:FindFirstChild("frost_boots")

                if frost_boots ~= nil then
                    local Children = frost_boots:GetChildren()

                    local function v10(p15) -- line: 126
                        -- upvalues: p13 (copy), p14 (copy), p12 (copy), AccessoryUtil (copy)
                        if not p15:IsA("Accessory") then
                            return
                        end

                        local clone = p15:Clone()

                        AccessoryUtil:setAccessoryTransparency(clone, 1)
                        AccessoryUtil:addAccessory(p13, clone)
                        p14:GiveTask(AccessoryUtil:tweenAccessoryTransparency(clone, 0.5, 3))
                        p12.winterBlizzardMaid:GiveTask(function() -- line: 132
                            -- upvalues: clone (copy), p14 (copy), AccessoryUtil (copy)
                            p14:GiveTask(AccessoryUtil:tweenAccessoryTransparency(clone, 1, 3))
                            task.delay(1, function() -- line: 134
                                -- upvalues: clone (copy)
                                clone:Destroy()
                            end)
                        end)
                        p14:GiveTask(clone)
                    end

                    for v11, v12 in Children do
                        v10(v12, v11 - 1, Children)
                    end
                end

                WeldUtil:weldCharacterAccessories(p13)
            end)
        end))
    end
end

KnitClient.CreateController(self.new())

return nil
