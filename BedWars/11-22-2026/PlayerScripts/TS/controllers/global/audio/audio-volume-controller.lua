-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local t1 = {
    {
        setting = Setting.AUDIO_GAMEPLAY_VOLUME,
        bus = AudioManager:getCategoryBus(AudioCategory.GAMEPLAY)
    },
    {
        setting = Setting.AUDIO_EFFECTS_VOLUME,
        bus = AudioManager:getCategoryBus(AudioCategory.EFFECTS)
    },
    {
        setting = Setting.AUDIO_UI_VOLUME,
        bus = AudioManager:getCategoryBus(AudioCategory.UI)
    },
    {
        setting = Setting.AUDIO_COSMETICS_VOLUME,
        bus = AudioManager:getCategoryBus(AudioCategory.COSMETICS)
    },
    {
        setting = Setting.AUDIO_AMBIENCE_VOLUME,
        bus = AudioManager:getCategoryBus(AudioCategory.AMBIENCE)
    },
    {
        setting = Setting.AUDIO_MUSIC_VOLUME,
        bus = AudioManager:getCategoryBus(AudioCategory.MUSIC)
    }
}
local t2 = {
    setting = Setting.AUDIO_MASTER_VOLUME,
    bus = AudioManager:getMasterBus()
}
local t3 = {}
local v1 = #t3
local v2 = #t1

table.move(t1, 1, v2, v1 + 1, t3)
t3[v1 + v2 + 1] = t2

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "AudioVolumeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 56
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "AudioVolumeController"
    p1.hydrated = false
end

function self.KnitStart(p2) -- line: 61
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.SettingChanged:connect(function(p3) -- line: 63
        -- upvalues: p2 (copy)
        if p2.hydrated then
            p2:applySetting(p3.setting, p3.value)
        end
    end)
    KnitClient.Controllers.SettingsController:waitForSettingsAsync():andThen(function(p4) -- line: 69
        -- upvalues: p2 (copy)
        p2:applyAllSettings(p4)
        p2.hydrated = true
    end)
end

function self.applyAllSettings(p5, p6) -- line: 75
    -- upvalues: t1 (copy), t2 (copy)
    for _, v5 in t1 do
        p5:applyRoute(v5, p6[v5.setting])
    end

    p5:applyRoute(t2, p6[t2.setting])
end

function self.applySetting(p7, p8, p9) -- line: 81
    -- upvalues: t3 (copy)
    if type(p9) ~= "number" then
        return nil
    end

    local v6

    for v7, v8 in t3 do
        local _ = v7 - 1

        if v8.setting == p8 == true then
            v6 = v8
            break
        end

        v6 = nil
    end

    if v6 then
        p7:applyRoute(v6, p9)
    end
end

function self.applyRoute(_, p11, p12) -- line: 103
    -- upvalues: AudioManager (copy), ConfigType (copy), getConfig (copy), Setting (copy)
    local v9 = p11.setting == Setting.AUDIO_MUSIC_VOLUME and getConfig(ConfigType.DisableBackgroundMusic)

    AudioManager:setBusVolume(p11.bus, if v9 then 0 else p12)
end

KnitClient.CreateController(self.new())

return nil
