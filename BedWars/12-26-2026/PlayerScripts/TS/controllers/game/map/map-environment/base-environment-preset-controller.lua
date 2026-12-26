-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GroupModifierBehavior, MathExtras, ModifierGroup = out.AudioCategory, out.GroupModifierBehavior, out.MathExtras, out.ModifierGroup
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Workspace = services.Lighting, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BaseEnvironmentSettings = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "base-environment-settings").BaseEnvironmentSettings
local ACTIVE_ENVIRONMENT_PRESET_ATTRIBUTE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").ACTIVE_ENVIRONMENT_PRESET_ATTRIBUTE
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "BaseEnvironmentPresetController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2, p3, p4, p5, p6) -- line: 32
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

function self.KnitStart(p7) -- line: 64
    -- upvalues: Workspace (copy), KnitController (copy), ACTIVE_ENVIRONMENT_PRESET_ATTRIBUTE (copy), default2 (copy), self (copy)
    KnitController.KnitStart(p7)

    if not self.weatherSyncConnected then
        self.weatherSyncConnected = true

        local function v2() -- line: 68
            -- upvalues: Workspace (copy), ACTIVE_ENVIRONMENT_PRESET_ATTRIBUTE (copy), self (copy)
            local Attribute = Workspace:GetAttribute(ACTIVE_ENVIRONMENT_PRESET_ATTRIBUTE)

            if Attribute ~= nil then
                self:setActivePreset(Attribute)
            end
        end

        Workspace:GetAttributeChangedSignal(ACTIVE_ENVIRONMENT_PRESET_ATTRIBUTE):Connect(v2)
        task.defer(v2)
    end

    default2.Client:Get("DynamicWeatherEventStarted"):Connect(function(p8) -- line: 78
        -- upvalues: p7 (copy)
        if p7.enabled and p8.preset == p7.preset then
            p7.weatherEventIsActive = true
            p7:onDynamicEventStarted()
        end
    end)
    default2.Client:Get("DynamicWeatherEventEnded"):Connect(function(p9) -- line: 84
        -- upvalues: p7 (copy)
        if not p7.enabled or p9.preset ~= p7.preset then
            return
        end

        p7.weatherEventIsActive = false
        p7.dynamicWeatherEventMaid:DoCleaning()
        p7:onDynamicEventEnded()
    end)
end

function self.setActivePreset(p10, p11) -- line: 92
    -- upvalues: KnitClient (copy), GameSound (copy)
    local v3

    for v4, v5 in p10.presetControllers do
        local _ = v4 - 1

        if v5.preset == p11 == true then
            v3 = v5
            break
        end

        v3 = nil
    end

    local presetControllers = p10.presetControllers

    local function v6(p12) -- line: 108
        return p12.enabled
    end

    local t3 = {}
    local n1 = 0

    for v7, v8 in presetControllers do
        local _ = v7 - 1

        if v8.enabled == true then
            n1 += 1
            t3[n1] = v8
        end
    end

    if #t3 == 0 and not v3 or #t3 == 1 and t3[1] == v3 then
        return nil
    end

    if not p10.baseEnvironmentCaptured then
        p10.baseEnvironment = KnitClient.Controllers.EnvironmentController:getCurrentEnvironment()
        p10.baseEnvironmentCaptured = true
    end

    for _, v9 in p10.presetControllers do
        v9:disable()
    end

    KnitClient.Controllers.EnvironmentController:cleanupEnvironment()
    KnitClient.Controllers.SkyboxController:clearSkybox()

    if v3 then
        if not v3.ambientSoundSettings or #v3.ambientSoundSettings == 0 then
            KnitClient.Controllers.AmbientAudioController:startAmbience(GameSound.WIND_AMBIENCE)
        end

        v3:enable()
    else
        if p10.baseEnvironment then
            KnitClient.Controllers.EnvironmentController:setupEnvironment(p10.baseEnvironment)
        end

        KnitClient.Controllers.AmbientAudioController:startAmbience(GameSound.WIND_AMBIENCE)
    end
end

function self.enable(p13) -- line: 146
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), default2 (copy)
    if p13.enabled then
        return nil
    end

    p13.maid:DoCleaning()
    p13.environmentMaid:DoCleaning()
    p13.dynamicWeatherEventMaid:DoCleaning()
    p13.activationId += 1
    p13.enabled = true
    p13.weatherEventIsActive = false
    p13.weatherIntensityInitialized = false
    p13.maid:GiveTask(function() -- line: 157
        -- upvalues: p13 (copy)
        p13.enabled = false
    end)

    if p13.environmentTable then
        KnitClient.Controllers.EnvironmentController:setupEnvironment(p13.environmentTable)
    end

    if p13.ambientSoundSettings ~= nil and #p13.ambientSoundSettings > 0 then
        KnitClient.Controllers.AmbientAudioController:stopAmbience()

        for _, v10 in p13.ambientSoundSettings do
            local v11 = AudioManager:playAudioPlayer(v10.ambientSoundName, {
                looped = true,
                category = AudioCategory.AMBIENCE
            })

            if v11 then
                local baseVolumeOverride = v10.baseVolumeOverride

                if baseVolumeOverride == nil then
                    baseVolumeOverride = v11.Volume
                end

                p13.ambientAudioPlayers[v10.ambientSoundName] = {
                    audioPlayer = v11,
                    originalVolume = baseVolumeOverride,
                    setting = v10
                }
            end
        end

        p13.maid:GiveTask(function() -- line: 189
            -- upvalues: p13 (copy)
            for _, v12 in p13.ambientAudioPlayers do
                v12.audioPlayer:Stop()
            end

            table.clear(p13.ambientAudioPlayers)
        end)
    end

    if p13.skyboxId ~= nil then
        KnitClient.Controllers.SkyboxController:setSkybox(p13.skyboxId)
    end

    local connection = default2.Client:Get("EnvironmentIntensityVarianceUpdate"):Connect(function(p14) -- line: 201
        -- upvalues: p13 (copy)
        p13:setIntensity(p14.newIntensity)
    end)

    p13.maid:GiveTask(function() -- line: 204
        -- upvalues: connection (copy)
        connection:Disconnect()
    end)

    local activationId = p13.activationId

    default2.Client:Get("RequestEnvironmentWeatherIntensityFromServer"):CallServerAsync():andThen(function(p15) -- line: 210
        -- upvalues: p13 (copy), activationId (copy)
        if p15 ~= nil and p13:isActivationActive(activationId) and not p13.weatherIntensityInitialized then
            p13:setIntensity(p15)
        end
    end)

    if p13.backgroundMusicOverride ~= nil and #p13.backgroundMusicOverride.sounds > 0 then
        task.delay(1, function() -- line: 218
            -- upvalues: p13 (copy), activationId (copy), KnitClient (copy)
            if not p13:isActivationActive(activationId) then
                return nil
            end

            local BackgroundMusicController = KnitClient.Controllers.BackgroundMusicController
            local soundId, volumeMultiplier = p13.backgroundMusicOverride.sounds[1].soundId, p13.backgroundMusicOverride.sounds[1].volumeMultiplier

            if volumeMultiplier == nil then
                volumeMultiplier = 1
            end

            local v13 = BackgroundMusicController:startMusic(soundId, nil, {
                volumeMultiplier = volumeMultiplier
            })

            if v13 then
                p13.maid:GiveTask(v13.maid)
            end
        end)
    end

    p13:onEnable()
end

function self.disable(p16) -- line: 240
    if not p16.enabled then
        return nil
    end

    p16.activationId += 1
    p16.enabled = false

    if p16.weatherEventIsActive then
        p16:onDynamicEventEnded()
    end

    p16.weatherEventIsActive = false
    p16.dynamicWeatherEventMaid:DoCleaning()
    p16.environmentMaid:DoCleaning()
    p16.maid:DoCleaning()
    p16:onDisable()

    for _, v14 in p16.ambientSoundVolumeTweens do
        v14:Cancel()
    end

    table.clear(p16.ambientSoundVolumeTweens)
    p16.weatherIntensityInitialized = false
end

function self.setIntensity(p17, p18) -- line: 260
    -- upvalues: MathExtras (copy), Linear (copy), default (copy), BaseEnvironmentSettings (copy)
    if not p17.enabled then
        return nil
    end

    p17.currentIntensity = p18

    for v15, v16 in p17.ambientAudioPlayers do
        if not v16.setting.intensityInfluencedDisabled then
            local Volume = v16.audioPlayer.Volume
            local volumeMultiplierMinOverride = v16.setting.volumeMultiplierMinOverride

            if volumeMultiplierMinOverride == nil then
                volumeMultiplierMinOverride = BaseEnvironmentSettings.AMBIENT_SOUND_VOLUME_MULTIPLIER_MIN
            end

            local volumeMultiplierMaxOverride = v16.setting.volumeMultiplierMaxOverride

            if volumeMultiplierMaxOverride == nil then
                volumeMultiplierMaxOverride = BaseEnvironmentSettings.AMBIENT_SOUND_VOLUME_MULTIPLIER_MAX
            end

            local v17 = MathExtras:lerp(volumeMultiplierMinOverride, volumeMultiplierMaxOverride, p18)
            local v18 = v16.originalVolume * v17
            local v19 = p17.ambientSoundVolumeTweens[v15]

            if v19 ~= nil then
                v19:Cancel()
            end

            local v20 = default(3, Linear, function(p19) -- line: 286
                -- upvalues: v16 (copy)
                v16.audioPlayer.Volume = p19
            end, Volume, v18)

            p17.ambientSoundVolumeTweens[v15] = v20
            v20:Play()
        end
    end

    p17:onIntensityChanged(p18)
    p17.weatherIntensityInitialized = true
end

function self.onDisable(_) -- line: 295
end

function self.isActivationActive(p21, p22) -- line: 297
    return p21.enabled and p21.activationId == p22
end

self.presetControllers = {}
self.weatherSyncConnected = false
self.baseEnvironmentCaptured = false

return {
    BaseEnvironmentPresetController = self
}
