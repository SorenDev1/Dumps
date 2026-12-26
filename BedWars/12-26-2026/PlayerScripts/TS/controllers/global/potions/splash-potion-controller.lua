-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ProjectileImpactZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network").ProjectileImpactZap
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "SplashPotionController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SplashPotionController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), ProjectileImpactZap (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    ProjectileImpactZap.On(function(p3, _, p5, _, _, _, _, _) -- line: 32
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local Name = p5.Name

        if Name == "sleep_splash_potion" then
            local clone = ReplicatedStorage.Assets.Effects.Potion.SleepSplashPotion:Clone()

            clone.CFrame = CFrame.new(p3)
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 3
            })
            AudioManager:playAudio(GameSound.SMOKE_GRENADE_POP, {
                position = p3
            })
        elseif Name == "poison_splash_potion" then
            local clone = ReplicatedStorage.Assets.Effects.Potion.PoisonSplashPotion:Clone()

            clone.CFrame = CFrame.new(p3)
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 3
            })
            AudioManager:playAudio(GameSound.SMOKE_GRENADE_POP, {
                position = p3
            })
        elseif Name == "heal_splash_potion" then
            local clone = ReplicatedStorage.Assets.Effects.Potion.HealSplashPotion:Clone()

            clone.CFrame = CFrame.new(p3)
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 3
            })
            AudioManager:playAudio(GameSound.SMOKE_GRENADE_POP, {
                position = p3
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
