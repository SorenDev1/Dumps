-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "FireCrackersKillEffect"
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
    -- upvalues: Maid (copy), Workspace (copy), MathUtil (copy), KillEffect (copy), self (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = false
    clone:PivotTo(p6)
    clone.Parent = Workspace
    v3:GiveTask(clone)
    KillEffect.hideCharacter(p3, p5)

    local n1 = 0
    local Descendants = clone:GetDescendants()

    local function v4(p7) -- line: 45
        return p7:IsA("BasePart")
    end

    local t4 = {}
    local n2 = 0

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("BasePart") == true then
            n2 += 1
            t4[n2] = v6
        end
    end

    local function v7(p8, p9) -- line: 58
        return p8.Position.Y > p9.Position.Y
    end

    table.sort(t4, v7)

    local function v8(p10) -- line: 63
        -- upvalues: v3 (copy), n1 (ref), MathUtil (copy), self (copy)
        local v10 = n1
        local v9 = v10 * MathUtil.randomFloatMaxInclusive(self.DELAY_RANGE.Min, self.DELAY_RANGE.Max)

        p10.CollisionGroup = "Players"
        p10.Anchored = false
        p10.CanCollide = true

        for v11, v12 in (p10:GetJoints()) do
            local _ = v11 - 1

            v3:GiveTask(task.delay(v9, function() -- line: 70
                -- upvalues: v12 (copy)
                v12:Destroy()
            end))
        end

        v3:GiveTask(task.delay(v9, function() -- line: 77
            -- upvalues: p10 (copy), v3 (copy), MathUtil (copy), self (copy)
            p10:ApplyImpulse((Vector3.new(math.random(-15, 15), math.random(10, 20), math.random(-15, 15))))
            self:playExplosionAtPart(p10, math.random(0.1, 0.25), v3)

            local v16 = math.random(1, 5)

            v3:GiveTask(task.spawn(function() -- line: 81
                -- upvalues: v16 (copy), p10 (copy), v3 (copy), MathUtil (copy), self (copy)
                local n3 = 0
                local v17 = false

                while true do
                    if v17 then
                        n3 += 1
                    else
                        v17 = true
                    end

                    if not (n3 < v16) then
                        break
                    end

                    task.wait(MathUtil.randomFloatMaxInclusive(0.5, 1))
                    self:playExplosionAtPart(p10, MathUtil.randomFloatMaxInclusive(0.25, 0.35), v3)

                    if n3 == v16 - 1 then
                        p10:Destroy()
                    else
                        p10:ApplyImpulse((Vector3.new(math.random(-15, 15), math.random(10, 20), math.random(-15, 15))))
                    end
                end
            end))
        end))
        n1 += 1
    end

    for v21, v22 in t4 do
        v8(v22, v21 - 1, t4)
    end

    task.delay(#t4 * self.DELAY_RANGE.Max + 5, function() -- line: 110
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    return v3
end

function self.playExplosionAtPart(_, p12, p13, p14) -- line: 115
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy), self (copy)
    local v23 = if p13 == nil then 0.5 else p13
    local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()

    clone.Position = p12.Position
    clone.Parent = Workspace
    p14:GiveTask(clone)
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 1,
        sizeMultiplier = v23
    })
    AudioManager:playAudio(RandomUtil.fromList(unpack(self.sounds)), {
        position = p12.Position,
        category = AudioCategory.COSMETICS
    })
end

self.sounds = {
    GameSound.FIRECRACKER_BANG_SHORT_1,
    GameSound.FIRECRACKER_BANG_SHORT_2,
    GameSound.FIRECRACKER_BANG_SHORT_3,
    GameSound.FIRECRACKER_BANG_SHORT_4,
    GameSound.FIRECRACKER_BANG_SHORT_5,
    GameSound.FIRECRACKER_BANG_SHORT_6,
    GameSound.FIRECRACKER_BANG_SHORT_7,
    GameSound.FIRECRACKER_BANG_SHORT_8,
    GameSound.FIRECRACKER_BANG_SHORT_9,
    GameSound.FIRECRACKER_BANG_SHORT_10
}
self.DELAY_RANGE = NumberRange.new(0.25, 0.4)

return self
