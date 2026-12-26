-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local AUGMENT_UPGRADE_EFFECT_DURATION = RuntimeLib.import(script, script.Parent, "armor-enchant", "armor-augment-manager-controller").AUGMENT_UPGRADE_EFFECT_DURATION
local t1 = {
    [StatusEffectType.ENCHANT_FIRE] = GameSound.FIRE_ENCHANT_APPLY,
    [StatusEffectType.ENCHANT_STATIC] = GameSound.STATIC_ENCHANT_APPLY,
    [StatusEffectType.ENCHANT_CRITICAL_STRIKE] = GameSound.CRIT_ENCHANT_APPLY,
    [StatusEffectType.ENCHANT_FOREST] = GameSound.FOREST_ENCHANT_APPLY,
    [StatusEffectType.ENCHANT_CLOUD] = GameSound.CLOUD_ENCHANT_APPLY,
    [StatusEffectType.ENCHANT_SOUL_REAVER] = GameSound.SOUL_REAVER_ENCHANT_APPLY,
    [StatusEffectType.ENCHANT_EXECUTE] = GameSound.EXECUTE_ENCHANT_APPLY,
    [StatusEffectType.ENCHANT_CLEAVE] = GameSound.CLEAVE_ENCHANT_APPLY,
    [StatusEffectType.ENCHANT_BERSERKER] = GameSound.BERSERKER_ENCHANT_APPLY,
    [StatusEffectType.ARMOR_ENCHANT_ABSORPTION] = GameSound.ABSORPTION_ENCHANT_APPLY,
    [StatusEffectType.ARMOR_ENCHANT_BLOCKING] = GameSound.BLOCKING_ENCHANT_APPLY,
    [StatusEffectType.ARMOR_ENCHANT_SAFEGUARD] = GameSound.SOUND_BARRIER_ENCHANT_APPLY,
    [StatusEffectType.ARMOR_ENCHANT_FROST] = GameSound.FROST_ENCHANT_APPLY,
    [StatusEffectType.ARMOR_ENCHANT_ENDURANCE] = GameSound.ENDURANCE_ENCHANT_APPLY,
    [StatusEffectType.ARMOR_ENCHANT_SWIFT] = GameSound.SWIFT_ENCHANT_APPLY,
    [StatusEffectType.TOOL_ENCHANT_CRITICAL_STRIKE] = GameSound.SHATTER_STRIKE_ENCHANT_APPLY,
    [StatusEffectType.TOOL_ENCHANT_EXPLOSIVE] = GameSound.EXPLOSIVE_ENCHANT_APPLY,
    [StatusEffectType.TOOL_ENCHANT_HEAVY_HITTER] = GameSound.HEAVY_HITTER_ENCHANT_APPLY,
    [StatusEffectType.TOOL_ENCHANT_EFFICIENCY] = GameSound.EFFICIENCY_ENCHANT_APPLY,
    [StatusEffectType.GROUNDED] = GameSound.GROUNDED_EFFECT_APPLY
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "EnchantAudioController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EnchantAudioController"
end

function self.KnitStart(p2) -- line: 53
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), StatusEffectType (copy), AUGMENT_UPGRADE_EFFECT_DURATION (copy), t1 (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 55
        -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), StatusEffectType (copy), AUGMENT_UPGRADE_EFFECT_DURATION (copy), t1 (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entityInstance)

        if not PlayerFromCharacter or PlayerFromCharacter ~= Players.LocalPlayer then
            return
        end

        local v3 = t1[p3.statusEffect]

        if v3 == "" or not v3 then
            return nil
        end

        local n1 = 1

        if p3.statusEffect == StatusEffectType.TOOL_ENCHANT_EXPLOSIVE or p3.statusEffect == StatusEffectType.ARMOR_ENCHANT_SWIFT then
            n1 = 0.6
        end

        task.delay(AUGMENT_UPGRADE_EFFECT_DURATION - 0.05, function() -- line: 67
            -- upvalues: v3 (copy), n1 (ref), AudioCategory (copy), AudioManager (copy)
            AudioManager:playAudio(v3, {
                volumeMultiplier = n1,
                category = AudioCategory.EFFECTS
            })
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
