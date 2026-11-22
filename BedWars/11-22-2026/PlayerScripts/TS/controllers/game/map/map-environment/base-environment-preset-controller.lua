-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GroupModifierBehavior, MathExtras, ModifierGroup = out.AudioCategory, out.GroupModifierBehavior, out.MathExtras, out.ModifierGroup
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Lighting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Lighting
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BaseEnvironmentSettings = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "base-environment-settings").BaseEnvironmentSettings
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "BaseEnvironmentPresetController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2, p3, p4, p5, p6) -- line: 29
    -- upvalues: GroupModifierBehavior (copy), ModifierGroup (copy), Maid (copy), make (copy), Lighting (copy), KnitController (copy), self (copy)
    KnitController.constructor(p1)
    p1.preset = p2
    p1.environmentTable = p3
    p1.ambientSoundSettings = p4
    p1.skyboxId = p5
    p1.backgroundMusicOverride = p6
    p1.Name = "BaseEnvironmentPresetController"
    p1.currentIntensity = 0
    p1.environmentMaid = Maid.new()
    p1.colorCorrectionModifier = ModifierGroup.new(Lighting:FindFirstChildOfClass("ColorCorrectionEffect") or make("ColorCorrectionEffect", {
        Parent = Lighting
    }), {
        baseProperties = {
            Contrast = 0.05,
            Saturation = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        behavior = GroupModifierBehavior.Merge
    })
    p1.ambientAudioPlayers = {}
    p1.ambientSoundVolumeTweens = {}
    p1.weatherIntensityInitialized = false
    p1.maid = Maid.new()
    p1.dynamicWeatherEventMaid = Maid.new()
    p1.enabled = false
    p1.activationId = 0
    p1.weatherEventIsActive = false
    table.insert(self.presetControllers, p1)
end

function self.KnitStart(p7) -- line: 61
    -- upvalues: KnitController (copy), default2 (copy), self (copy)
    KnitController.KnitStart(p7)

    if not self.setupWeatherConnected then
        self.setupWeatherConnected = true
        default2.Client:Get("SetupWeather"):Connect(function(p8) -- line: 65
            -- upvalues: self (copy)
            self:setActivePreset(p8.preset)
        end)
    end

    default2.Client:Get("DynamicWeatherEventStarted"):Connect(function(p9) -- line: 70
        -- upvalues: p7 (copy)
        if p7.enabled and p9.preset == p7.preset then
            p7.weatherEventIsActive = true
            p7:onDynamicEventStarted()
        end
    end)
    default2.Client:Get("DynamicWeatherEventEnded"):Connect(function(p10) -- line: 76
        -- upvalues: p7 (copy)
        if not p7.enabled or p10.preset ~= p7.preset then
            return
        end

        p7.weatherEventIsActive = false
        p7.dynamicWeatherEventMaid:DoCleaning()
        p7:onDynamicEventEnded()
    end)
end

function self.setActivePreset(p11, p12) -- line: 84
    -- upvalues: KnitClient (copy), GameSound (copy)
    local v2

    for v3, v4 in p11.presetControllers do
        local _ = v3 - 1

        if v4.preset == p12 == true then
            v2 = v4
            break
        end

        v2 = nil
    end

    local presetControllers = p11.presetControllers

    local function v5(p13) -- line: 100
        return p13.enabled
    end

    local t3 = {}
    local n1 = 0

    for v6, v7 in presetControllers do
        local _ = v6 - 1

        if v7.enabled == true then
            n1 += 1
            t3[n1] = v7
        end
    end

    if #t3 == 0 and not v2 or #t3 == 1 and t3[1] == v2 then
        return nil
    end

    if not p11.baseEnvironmentCaptured then
        p11.baseEnvironment = KnitClient.Controllers.EnvironmentController:getCurrentEnvironment()
        p11.baseEnvironmentCaptured = true
    end

    for _, v8 in p11.presetControllers do
        v8:disable()
    end

    KnitClient.Controllers.EnvironmentController:cleanupEnvironment()
    KnitClient.Controllers.SkyboxController:clearSkybox()

    if v2 then
        if not v2.ambientSoundSettings or #v2.ambientSoundSettings == 0 then
            KnitClient.Controllers.AmbientAudioController:startAmbience(GameSound.WIND_AMBIENCE)
        end

        v2:enable()
    else
        if p11.baseEnvironment then
            KnitClient.Controllers.EnvironmentController:setupEnvironment(p11.baseEnvironment)
        end

        KnitClient.Controllers.AmbientAudioController:startAmbience(GameSound.WIND_AMBIENCE)
    end
end

function self.enable(p14) -- line: 138
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), default2 (copy)
    if p14.enabled then
        return nil
    end

    p14.maid:DoCleaning()
    p14.environmentMaid:DoCleaning()
    p14.dynamicWeatherEventMaid:DoCleaning()
    p14.activationId += 1
    p14.enabled = true
    p14.weatherEventIsActive = false
    p14.weatherIntensityInitialized = false
    p14.maid:GiveTask(function() -- line: 149
        -- upvalues: p14 (copy)
        p14.enabled = false
    end)

    if p14.environmentTable then
        KnitClient.Controllers.EnvironmentController:setupEnvironment(p14.environmentTable)
    end

    if p14.ambientSoundSettings ~= nil and #p14.ambientSoundSettings > 0 then
        KnitClient.Controllers.AmbientAudioController:stopAmbience()

        for _, v9 in p14.ambientSoundSettings do
            local v10 = AudioManager:playAudioPlayer(v9.ambientSoundName, {
                looped = true,
                category = AudioCategory.AMBIENCE
            })

            if v10 then
                local baseVolumeOverride = v9.baseVolumeOverride

                if baseVolumeOverride == nil then
                    baseVolumeOverride = v10.Volume
                end

                p14.ambientAudioPlayers[v9.ambientSoundName] = {
                    audioPlayer = v10,
                    originalVolume = baseVolumeOverride,
                    setting = v9
                }
            end
        end

        p14.maid:GiveTask(function() -- line: 181
            -- upvalues: p14 (copy)
            for _, v11 in p14.ambientAudioPlayers do
                v11.audioPlayer:Stop()
            end

            table.clear(p14.ambientAudioPlayers)
        end)
    end

    if p14.skyboxId ~= nil then
        KnitClient.Controllers.SkyboxController:setSkybox(p14.skyboxId)
    end

    local connection = default2.Client:Get("EnvironmentIntensityVarianceUpdate"):Connect(function(p15) -- line: 193
        -- upvalues: p14 (copy)
        p14:setIntensity(p15.newIntensity)
    end)

    p14.maid:GiveTask(function() -- line: 196
        -- upvalues: connection (copy)
        connection:Disconnect()
    end)
    default2.Client:Get("RequestEnvironmentWeatherIntensityFromServer"):CallServerAsync():andThen(function(p16) -- line: 201
        -- upvalues: p14 (copy)
        if p16 ~= nil then
            p14:setIntensity(p16)
        end
    end)

    if p14.backgroundMusicOverride ~= nil and #p14.backgroundMusicOverride.sounds > 0 then
        local activationId = p14.activationId

        task.delay(1, function() -- line: 210
            -- upvalues: p14 (copy), activationId (copy), KnitClient (copy)
            if not p14:isActivationActive(activationId) then
                return nil
            end

            local BackgroundMusicController = KnitClient.Controllers.BackgroundMusicController
            local soundId, volumeMultiplier = p14.backgroundMusicOverride.sounds[1].soundId, p14.backgroundMusicOverride.sounds[1].volumeMultiplier

            if volumeMultiplier == nil then
                volumeMultiplier = 1
            end

            local v12 = BackgroundMusicController:startMusic(soundId, nil, {
                volumeMultiplier = volumeMultiplier
            })

            if v12 then
                p14.maid:GiveTask(v12.maid)
            end
        end)
    end

    p14:onEnable()
end

function self.disable(p17) -- line: 232
    if not p17.enabled then
        return nil
    end

    p17.activationId += 1
    p17.enabled = false

    if p17.weatherEventIsActive then
        p17:onDynamicEventEnded()
    end

    p17.weatherEventIsActive = false
    p17.dynamicWeatherEventMaid:DoCleaning()
    p17.environmentMaid:DoCleaning()
    p17.maid:DoCleaning()
    p17:onDisable()

    for _, v13 in p17.ambientSoundVolumeTweens do
        v13:Cancel()
    end

    table.clear(p17.ambientSoundVolumeTweens)
    p17.weatherIntensityInitialized = false
end

function self.setIntensity(p18, p19) -- line: 252
    -- upvalues: MathExtras (copy), Linear (copy), default (copy), BaseEnvironmentSettings (copy)
    if not p18.enabled then
        return nil
    end

    p18.currentIntensity = p19

    for v14, v15 in p18.ambientAudioPlayers do
        if not v15.setting.intensityInfluencedDisabled then
            local Volume = v15.audioPlayer.Volume
            local volumeMultiplierMinOverride = v15.setting.volumeMultiplierMinOverride

            if volumeMultiplierMinOverride == nil then
                volumeMultiplierMinOverride = BaseEnvironmentSettings.AMBIENT_SOUND_VOLUME_MULTIPLIER_MIN
            end

            local volumeMultiplierMaxOverride = v15.setting.volumeMultiplierMaxOverride

            if volumeMultiplierMaxOverride == nil then
                volumeMultiplierMaxOverride = BaseEnvironmentSettings.AMBIENT_SOUND_VOLUME_MULTIPLIER_MAX
            end

            local v16 = MathExtras:lerp(volumeMultiplierMinOverride, volumeMultiplierMaxOverride, p19)
            local v17 = v15.originalVolume * v16
            local v18 = p18.ambientSoundVolumeTweens[v14]

            if v18 ~= nil then
                v18:Cancel()
            end

            local v19 = default(3, Linear, function(p20) -- line: 278
                -- upvalues: v15 (copy)
                v15.audioPlayer.Volume = p20
            end, Volume, v17)

            p18.ambientSoundVolumeTweens[v14] = v19
            v19:Play()
        end
    end

    p18:onIntensityChanged(p19)
    p18.weatherIntensityInitialized = true
end

function self.onDisable(_) -- line: 287
end

function self.isActivationActive(p22, p23) -- line: 289
    return p22.enabled and p22.activationId == p23
end

self.presetControllers = {}
self.setupWeatherConnected = false
self.baseEnvironmentCaptured = false

return {
    BaseEnvironmentPresetController = self
}
