-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "BlessedHeavenKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 31
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 35
    -- upvalues: AudioCategory (copy), AudioManager (copy), Linear (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), WeldUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Effects.BlessedWings:Clone()

    clone2.Parent = clone
    WeldUtil:weldCharacterAccessories(clone)
    v3:GiveTask(clone2)

    local v4 = GameAnimationUtil:playAnimation(clone:FindFirstChildWhichIsA("Humanoid"):FindFirstChild("Animator"), AnimationType.HEAVEN_ASCEND)

    v4.Looped = true
    v3:GiveTask(function() -- line: 55
        -- upvalues: v4 (copy)
        v4:Stop()
    end)

    local clone3 = ReplicatedStorage.Assets.Effects.HeavenBlessed:Clone()

    clone3:PivotTo(clone.PrimaryPart.CFrame)
    clone3.Parent = Workspace
    v3:GiveTask(clone3)

    local clone4 = ReplicatedStorage.Assets.Misc.HeavenlyHarp:Clone()

    clone4:PivotTo(clone.PrimaryPart.CFrame + Vector3.new(7, 0, 7))
    clone4.Parent = Workspace
    clone4.RootPart.Anchored = true
    v3:GiveTask(clone4)

    local v5 = p6 + Vector3.new(0, 30, 0)

    default(7, Linear, function(p7) -- line: 74
        -- upvalues: p6 (copy), clone (copy), v5 (copy)
        if not clone.PrimaryPart then
            return nil
        end

        clone:PivotTo(p6:Lerp(v5, p7))
    end)
    AudioManager:playAudio(GameSound.HEAVEN_ASCEND, {
        rollOffMaxDistance = 50,
        volumeMultiplier = 0.5,
        parent = clone4.PrimaryPart,
        category = AudioCategory.COSMETICS
    })
    task.delay(5, function() -- line: 86
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    return v3
end

return self
