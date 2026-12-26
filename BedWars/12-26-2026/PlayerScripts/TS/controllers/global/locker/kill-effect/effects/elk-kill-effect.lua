-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.AudioManager
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scalePart = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scalePart
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect

local function v1(p1) -- line: 20
    -- upvalues: Linear (copy)
    return (Vector3.new(Linear(p1, -100, 200, 4.8), 0, 0))
end

local function v3(p2) -- line: 25
    -- upvalues: Linear (copy)
    if p2 <= 1 then
        return (Linear(p2, 1, -1, 1))
    end

    if p2 <= 3.8 then
        return 0
    end

    return (Linear(p2 - 3.8, 0, 1, 1))
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "ElkKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 46
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, p4) -- line: 50
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p3, p4)
    KillEffect.setPlayDefaultKillEffect(p3, false)
end

function self.onKill(p5, _, p7, p8) -- line: 54
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Linear (copy), Maid (copy), scalePart (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v6 = Maid.new()

    p7.Archivable = true

    local clone = p7:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    KillEffect.hideCharacter(p5, p7)
    v6:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Effects.ElkKillEffect:Clone()

    clone2.PrimaryPart.Anchored = true
    clone2:PivotTo(p8)
    clone2.Parent = Workspace
    EffectUtil:playEffects({
        clone2.body_mesh.Particle
    }, nil, {
        destroyAfterSec = 4.8
    })
    v6:GiveTask(clone2)
    v6:GiveTask(AudioManager:playAudio(GameSound.ELK_SUMMON, {
        rollOffMaxDistance = 100,
        position = clone:GetPrimaryPartCFrame().Position,
        parent = clone.PrimaryPart,
        category = AudioCategory.COSMETICS
    }))
    v6:GiveTask(AudioManager:playAudio(GameSound.ELK_CHARGING_LOOP, {
        volumeMultiplier = 2,
        rollOffMaxDistance = 150,
        position = clone2:GetPrimaryPartCFrame().Position,
        parent = clone2.PrimaryPart,
        category = AudioCategory.COSMETICS
    }))

    local v7 = AnimationUtil:playAnimation(clone2.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.ELK_CHARGING), {
        looped = true
    })

    if v7 then
        v6:GiveTask(v7)
    end

    local v8 = false
    local n1 = 0

    v6:GiveTask(RunService.Heartbeat:Connect(function(p9) -- line: 93
        -- upvalues: p8 (copy), clone (copy), clone2 (copy), v8 (ref), n1 (ref), AudioCategory (copy), AudioManager (copy), Linear (copy), scalePart (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        n1 += p9

        local body_mesh = clone2.body_mesh
        local v9 = n1

        if v9 <= 1 then
            body_mesh.Transparency = Linear(v9, 1, -1, 1)
        elseif v9 <= 3.8 then
            body_mesh.Transparency = 0
        else
            body_mesh.Transparency = Linear(v9 - 3.8, 0, 1, 1)
        end

        local v12 = Vector3.new(Linear(n1, -100, 200, 4.8), 0, 0)
        local v15 = v12 - Vector3.new(Linear(n1 + 0.05, -100, 200, 4.8), 0, 0)
        local v16 = if v15.Magnitude > 0 then CFrame.Angles(0, -3.141592653589793, 0):VectorToWorldSpace(v15.Unit) else Vector3.new(1, 0, 0)
        local v20 = p8.Position + v12 + Vector3.new(0, math.sin(n1 * 3), 0)

        clone2:PivotTo(CFrame.lookAt(v20, v20 + v16))

        if p8.Position.X + v12.X > p8.Position.X then
            if not v8 then
                AudioManager:playAudio(GameSound.ELK_UPPERCUT, {
                    rollOffMaxDistance = 100,
                    position = clone2:GetPrimaryPartCFrame().Position,
                    parent = clone2.PrimaryPart,
                    category = AudioCategory.COSMETICS
                })
                clone:BreakJoints()

                local Descendants = clone:GetDescendants()

                local function v21(p10) -- line: 114
                    -- upvalues: v16 (copy)
                    if not p10:IsA("BasePart") then
                        return
                    end

                    p10.CanCollide = false
                    p10.AssemblyLinearVelocity = (v16 + Vector3.new(0, 1, 0)).Unit * Vector3.new(math.random(50, 100), math.random(100, 200), math.random(50, 100))
                end

                for v24, v25 in Descendants do
                    v21(v25, v24 - 1, Descendants)
                end

                local clone3 = ReplicatedStorage.Assets.Effects.SnowBlast:Clone()

                scalePart(clone3, 5)
                clone3.Parent = Workspace
                EffectUtil:playEffects({
                    clone3
                }, nil)
                clone3.CFrame = CFrame.new(clone.PrimaryPart.Position)
                task.delay(2, function() -- line: 131
                    -- upvalues: clone3 (copy)
                    clone3:Destroy()
                end)
            end

            v8 = true
        end
    end))
    task.delay(4.8, function() -- line: 138
        -- upvalues: v6 (copy)
        v6:DoCleaning()
    end)

    return v6
end

return self
