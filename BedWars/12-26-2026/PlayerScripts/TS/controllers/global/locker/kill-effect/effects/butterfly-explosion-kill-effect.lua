-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "ButterflyExplosionKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 29
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 33
    -- upvalues: AudioCategory (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local _DamageHighlight_ = clone:FindFirstChild("_DamageHighlight_")

    if _DamageHighlight_ then
        _DamageHighlight_:Destroy()
    end

    local Descendants = clone:GetDescendants()

    local function v4(p7) -- line: 50
        if p7:IsA("GuiObject") or p7:IsA("UIStroke") or p7:IsA("Decal") then
            p7.Transparency = 1
        end
    end

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("GuiObject") or v6:IsA("UIStroke") or v6:IsA("Decal") then
            v6.Transparency = 1
        end
    end

    AudioManager:playAudio(GameSound.BREAK_FROZEN_BLOCK, {
        position = p6.Position,
        category = AudioCategory.COSMETICS
    })

    local clone2 = ReplicatedStorage.Assets.Effects.AeryKillEffect:Clone()

    clone2:PivotTo(p6)
    clone2.Parent = Workspace
    v3:GiveTask(clone2)
    EffectUtil:playInstanceEffects({
        clone2
    }, {
        destroyAfterSec = 5
    })
    p3:fade(clone:GetDescendants(), "out", 1.5)
    v3:GiveTask((AudioManager:playAudio(GameSound.AERY_BUTTERFLY_SOUND_EFFECT, {
        position = p6.Position
    })))
    task.delay(5, function() -- line: 78
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    return v3
end

function self.fade(_, p9, p10, p11) -- line: 83
    -- upvalues: Linear (copy), default (copy)
    local function v7(p12) -- line: 85
        -- upvalues: p10 (copy), p11 (copy), Linear (copy), default (copy)
        if not p12:IsA("BasePart") then
            return
        end

        local default2, v8, Linear2, v9, v10, v11

        if p11 == 0 then
            v11 = true
        elseif p11 == p11 and p11 then
            default2 = default
            v8 = p11
            Linear2 = Linear

            v9 = function(p13) -- line: 88
                -- upvalues: p12 (copy)
                p12.LocalTransparencyModifier = p13
            end

            v10 = if p10 == "in" then 1 else 0
            v11 = false
        else
            v11 = true
        end

        if not v11 then
            default2(v8, Linear2, v9, v10, p10 == "in" and 0 or 1):Play()
        else
            p12.LocalTransparencyModifier = p10 == "in" and 0 or 1
        end
    end

    for v12, v13 in p9 do
        v7(v13, v12 - 1, p9)
    end
end

return self
