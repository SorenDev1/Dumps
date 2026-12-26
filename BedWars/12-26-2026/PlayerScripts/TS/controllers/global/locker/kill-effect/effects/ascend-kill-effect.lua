-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "Anonymous"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 26
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, _) -- line: 30
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), Maid (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.Parent = Workspace
    v3:GiveTask(clone)
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(AudioManager:playAudio(GameSound.ASCEND, {
        position = clone:GetPivot().Position
    }))

    local v4 = AnimationUtil:playAnimation(clone:FindFirstChild("Humanoid"):FindFirstChild("Animator"), GameAnimationUtil:getAssetId(AnimationType.ASCEND), {
        looped = false
    })

    v3:GiveTask(function() -- line: 44
        -- upvalues: v4 (copy)
        local v5 = v4

        if v4 ~= nil then
            v5 = v4:Destroy()
        end

        return v5
    end)

    if v4 ~= nil then
        v4.Stopped:Connect(function() -- line: 53
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end

    return v3
end

return self
