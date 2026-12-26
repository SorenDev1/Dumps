-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect

local function v1(p1) -- line: 17
    -- upvalues: Linear (copy)
    return (Vector3.new(Linear(p1, -150, 300, 4), -100 / (((p1 - 2) / 0.5) ^ 2 + 2) + 50 + 6, 0))
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "BirdKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p2, p3) -- line: 36
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p2, p3)
    KillEffect.setPlayDefaultKillEffect(p2, false)
end

function self.onKill(p4, _, p6, p7) -- line: 40
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Linear (copy), src (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), KillEffect (copy)
    local v6 = Maid.new()

    p6.Archivable = true

    local clone = p6:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    KillEffect.hideCharacter(p4, p6)
    v6:GiveTask(clone)

    local v7 = src.GroupMotor.new({
        x = 0,
        y = 0,
        z = 0
    })

    v6:GiveTask(function() -- line: 53
        -- upvalues: v7 (copy)
        v7:destroy()
    end)

    local clone2 = ReplicatedStorage.Assets.Effects.BirdKillEffect:Clone()

    clone2.PrimaryPart.Anchored = true
    clone2:PivotTo(p7)
    clone2.Parent = Workspace
    v6:GiveTask(clone2)
    AudioManager:playAudio(GameSound.WHITE_RAVEN_FLYING_LOOP, {
        volumeMultiplier = 2,
        rollOffMaxDistance = 150,
        position = clone2:GetPrimaryPartCFrame().Position,
        parent = clone2.PrimaryPart
    })

    local v8 = AnimationUtil:playAnimation(clone2.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.RAVEN_LOOP), {
        looped = true
    })

    if v8 then
        v6:GiveTask(v8)
    end

    local v9
    local n1 = 0

    v6:GiveTask(RunService.Heartbeat:Connect(function(p8) -- line: 76
        -- upvalues: p7 (copy), clone (copy), v7 (copy), clone2 (copy), v9 (ref), n1 (ref), AudioManager (copy), Linear (copy), src (copy), GameSound (copy)
        n1 += p8

        local v10 = n1
        local v13 = Vector3.new(Linear(v10, -150, 300, 4), -100 / (((v10 - 2) / 0.5) ^ 2 + 2) + 50 + 6, 0)
        local v14 = n1 + 0.05
        local v17 = v13 - Vector3.new(Linear(v14, -150, 300, 4), -100 / (((v14 - 2) / 0.5) ^ 2 + 2) + 50 + 6, 0)
        local v18 = if v17.Magnitude > 0 then v17.Unit else Vector3.new(1, 0, 0)
        local v22 = p7.Position + v13 + Vector3.new(0, math.sin(n1 * 3) * 3, 0)

        clone2:PivotTo(CFrame.lookAt(v22, v22 + v18))

        if not (p7.Position.X + v13.X > p7.Position.X) then
            return
        end

        if v9 == nil then
            v9 = clone:GetPrimaryPartCFrame().Y - clone2:GetPrimaryPartCFrame().Y
            AudioManager:playAudio(GameSound.WHITE_RAVEN_SNATCH, {
                rollOffMaxDistance = 100,
                position = clone2:GetPrimaryPartCFrame().Position,
                parent = clone2.PrimaryPart
            })
        end

        local v23, v24, v25 = (clone2:GetPrimaryPartCFrame() * CFrame.Angles(0, 3.141592653589793, 0)):ToOrientation()

        v7:setGoal({
            x = src.Spring.new(v23, {
                frequency = 2,
                dampingRatio = 0.1
            }),
            y = src.Spring.new(v24, {
                frequency = 1,
                dampingRatio = 0.1
            }),
            z = src.Spring.new(v25, {
                frequency = 1,
                dampingRatio = 0.1
            })
        })

        local v26 = v7:getValue()
        local PrimaryPartCFrame = clone2:GetPrimaryPartCFrame()
        local v27 = CFrame.new(0, v9, 0)

        clone:PivotTo(CFrame.new((PrimaryPartCFrame * v27).Position) * CFrame.fromOrientation(v26.x, v26.y, v26.z))
    end))
    task.delay(4.8, function() -- line: 122
        -- upvalues: v6 (copy)
        v6:DoCleaning()
    end)

    return v6
end

return self
