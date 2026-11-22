-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "StarsKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 27
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, ...)
end

function self.onKill(_, _, _, p5) -- line: 30
    -- upvalues: RuntimeLib (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local v3 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.StarParticle:Clone()

    GameQueryUtil:setQueryIgnored(clone, true)
    clone.Transparency = 1
    clone.CFrame = p5
    clone.Parent = Workspace
    v3:GiveTask(clone)

    local Children = clone.Attachment:GetChildren()

    local function v4(p6) -- line: 40
        if p6:IsA("ParticleEmitter") then
            p6.Enabled = false
        end
    end

    for v5, v6 in Children do
        local _ = v5 - 1

        if v6:IsA("ParticleEmitter") then
            v6.Enabled = false
        end
    end

    v3:GiveTask(AudioManager:playAudio(GameSound.STAR_KILL_EFFECT, {
        position = p5.Position
    }))
    EffectUtil:playInstanceEffects({
        clone
    })
    RuntimeLib.Promise.delay(4):andThen(function() -- line: 53
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    return v3
end

return self
