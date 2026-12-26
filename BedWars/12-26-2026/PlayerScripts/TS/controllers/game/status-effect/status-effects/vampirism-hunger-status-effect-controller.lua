-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "VampirismHungerStatusEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VampirismHungerStatusEffectController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), default (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("CursedCoffinHitPlayer", function(p3) -- line: 34
        -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if StatusEffectUtil:isActive(p3.healer, StatusEffectType.VAMPIRISM) then
            local LifeStealController = KnitClient.Controllers.LifeStealController
            local healer, enemy, config = p3.healer, p3.enemy, p3.config

            if config ~= nil then
                config = config.beamColors
            end

            local t4 = {
                extraBeams = config
            }
            local config2 = p3.config

            t4.mainBeamColor = if config2 ~= nil then config2.mainBeamColor else config2
            LifeStealController:playRegenEffect(healer, enemy, t4)

            local CURSED_COFFIN_LIFESTEAL_HIT = GameSound.CURSED_COFFIN_LIFESTEAL_HIT
            local PrimaryPart

            if p3.healer ~= Players.LocalPlayer.Character then
                PrimaryPart = p3.healer.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            end

            local t5 = {
                position = PrimaryPart
            }
            local config3 = p3.config

            t5.volumeMultiplier = if config3 ~= nil then config3.volumeMultiplier else config3
            AudioManager:playAudio(CURSED_COFFIN_LIFESTEAL_HIT, t5)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 77
        -- upvalues: StatusEffectType (copy)
        if p4.statusEffect ~= StatusEffectType.VAMPIRISM then
            return
        end

        for _, child in p4.entityInstance:GetChildren() do
            if child.Name == "VampireCape" then
                child:Destroy()
            end
        end
    end)
    default.Client:OnEvent("CursedCoffinPlayHungrySound", function(p5) -- line: 86
        -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), GameSound (copy)
        if p5.entityInstance == Players.LocalPlayer.Character then
            AudioManager:playAudio(GameSound.CURSED_COFFIN_HUNGRY, {
                category = AudioCategory.EFFECTS
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
