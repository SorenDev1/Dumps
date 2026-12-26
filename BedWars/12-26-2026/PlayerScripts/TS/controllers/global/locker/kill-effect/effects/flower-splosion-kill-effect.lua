-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, RandomUtil, AudioManager = out.GameQueryUtil, out.RandomUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "FlowerSplosionKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 28
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, ...)
    p1.springColors = {
        Color3.fromRGB(249, 150, 174),
        Color3.fromRGB(159, 244, 223),
        Color3.fromRGB(246, 240, 163),
        Color3.fromRGB(107, 206, 238),
        Color3.fromRGB(217, 182, 253),
        Color3.fromRGB(135, 221, 89),
        Color3.fromRGB(4, 118, 7)
    }
end

function self.onKill(p2, _, _, p5) -- line: 32
    -- upvalues: RuntimeLib (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local v3 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.FlowerSplosionEffect:Clone()

    GameQueryUtil:setQueryIgnored(clone, true)
    clone.Transparency = 1
    clone.CFrame = p5
    clone.Parent = Workspace
    v3:GiveTask(clone)

    local Attachment = clone.Attachment

    for v4, v5 in {
            Attachment.Flower,
            Attachment.Flower1,
            Attachment.Flower2,
            Attachment.Flower3
        } do
        local _ = v4 - 1
        local v6 = RandomUtil.fromList(p2.springColors)[1]

        v5.Color = ColorSequence.new(v6)
    end

    v3:GiveTask(AudioManager:playAudio(GameSound.STAR_KILL_EFFECT, {
        position = p5.Position
    }))
    EffectUtil:playInstanceEffects({
        clone
    })
    RuntimeLib.Promise.delay(4):andThen(function() -- line: 55
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    return v3
end

return self
