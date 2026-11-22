-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "RocketKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 27
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 31
    -- upvalues: AudioManager (copy), InQuad (copy), Maid (copy), scaleModel (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()

    task.delay(8, function() -- line: 33
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    local v4 = p6 * CFrame.new(0, 5, 0)
    local v5 = v4 * CFrame.Angles(0, -1.5707963267948966, 0)

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(v4)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Effects.RocketKillEffect:Clone()

    clone2:PivotTo(v5)
    clone2.Parent = Workspace
    v3:GiveTask(clone2)

    local v6 = AudioManager:playAudio(GameSound.ROCKET_KILL_EFFECT, {
        rollOffMaxDistance = 100,
        position = clone2:GetPrimaryPartCFrame().Position,
        parent = clone2.PrimaryPart
    })
    local Attachment = clone2.Main.Attachment

    Attachment.Parent = nil
    scaleModel(clone2, 0.01)
    Attachment.Parent = clone2.Main
    v3:GiveTask(p3:scaleModel(clone2, 100, TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut)).Completed:Connect(function() -- line: 62
        -- upvalues: p3 (copy), v3 (copy), v4 (copy), v5 (copy), clone (copy), clone2 (copy), v6 (copy), Attachment (copy), AudioManager (copy), InQuad (copy), default (copy)
        task.wait(0.3)
        Attachment.ParticleEmitter.Enabled = true
        task.wait(0.5)

        local v7 = v6

        if v6 ~= nil then
            v7 = v6:getAudioPlayer()
        end

        if v7 then
            AudioManager:setSpatialAttenuation(v7, {
                maxDistance = 300
            })
        end

        default(2, InQuad, function(p7) -- line: 76
            -- upvalues: v4 (copy), v5 (copy), clone (copy), clone2 (copy)
            if clone2.PrimaryPart then
                clone2:PivotTo(v5 * CFrame.new(0, p7, 0))
            end

            if clone.PrimaryPart then
                clone:PivotTo(v4 * CFrame.new(0, p7, 0))
            end
        end, 0, 600):Wait()
        Attachment.ParticleEmitter.Enabled = false
        p3:hideCharacter(clone)
        v3:GiveTask(p3:scaleModel(clone2, 0.4, TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)))
    end))

    return v3
end

return self
