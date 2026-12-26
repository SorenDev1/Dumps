-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "Anonymous"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 23
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, ...)
end

function self.onKill(_, _, p4, p5) -- line: 26
    -- upvalues: AudioManager (copy), Maid (copy), ReplicatedStorage (copy), GameSound (copy), EffectUtil (copy)
    local v3 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.BatExplosion:Clone()

    clone.Parent = p4
    clone.Position = p4:GetPivot().Position
    EffectUtil:playEffects({
        clone.Explosion
    })
    v3:GiveTask(clone)
    v3:GiveTask(AudioManager:playAudio(GameSound.BAT_EXPLOSION, {
        position = p5.Position
    }))

    return v3
end

return self
