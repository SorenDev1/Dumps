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
    -- upvalues: RuntimeLib (copy), AnimationUtil (copy), AudioManager (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), Maid (copy), KillEffect (copy)
    p5.Archivable = true

    local clone = p5:Clone()

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Material = Enum.Material.Glass
            descendant.Color = Color3.fromRGB(255, 215, 0)

            if descendant:IsA("MeshPart") then
                descendant.TextureID = ""
            end
        elseif descendant:IsA("Texture") or descendant:IsA("Shirt") then
            descendant:Destroy()
        end
    end

    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    AudioManager:playAudio(GameSound.STATUE, {
        position = clone:GetPrimaryPartCFrame().Position
    })
    AnimationUtil:playAnimation(clone:FindFirstChild("Humanoid"):FindFirstChild("Animator"), GameAnimationUtil:getAssetId(AnimationType.STATUE), {
        looped = false
    })
    RuntimeLib.Promise.delay(2.8):andThen(function() -- line: 56
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    return Maid.new()
end

return self
