-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InExpo, InQuart, Linear, OutExpo = v1.InExpo, v1.InQuart, v1.Linear, v1.OutExpo
local OutQuart = v1.OutQuart
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local v2 = Random.new()
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "IceBlockKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 36
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 40
    -- upvalues: RuntimeLib (copy), GameQueryUtil (copy), AudioManager (copy), InExpo (copy), InQuart (copy), Linear (copy), OutExpo (copy), OutQuart (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy), GameWorldUtil (copy), KillEffect (copy), v2 (copy)
    local v5 = Maid.new()
    local v6 = true

    p5.Archivable = true

    local clone = p5:Clone()

    clone:PivotTo(p6)
    clone.Parent = Workspace
    clone.HumanoidRootPart.Anchored = false
    clone.Humanoid:ChangeState(Enum.HumanoidStateType.Physics)
    KillEffect.hideCharacter(p3, p5)
    v5:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Effects.FracturedIceBlock:Clone()

    clone2:PivotTo(clone:GetPivot())
    clone2.Parent = Workspace

    local v7 = AudioManager:playAudioPlayer(GameSound.WINTER_BOSS_FROST_LOOP, {
        looped = true,
        volumeMultiplier = 0,
        position = p6.Position,
        parent = clone.HumanoidRootPart
    })

    if v7 then
        v5:GiveTask(function() -- line: 62
            -- upvalues: v7 (copy)
            v7:Destroy()
        end)
    end

    local t4 = {}

    for _, child in clone2:GetChildren() do
        if child:IsA("BasePart") then
            child.Material = Enum.Material.Glass
            GameQueryUtil:setQueryIgnored(child, true)

            local t5 = {
                size = child.Size
            }

            t5.origin = child.Position + Vector3.new(v2:NextNumber(-6, 6), v2:NextNumber(-6, 6), v2:NextNumber(-6, 6))
            t5.position = child.Position
            t4[child] = t5
            child.Size = Vector3.new(0, 0, 0)
        end
    end

    v5:GiveTask(clone2)

    local v10 = RuntimeLib.Promise.new(function() -- line: 84
        -- upvalues: p6 (copy), v5 (copy), v6 (ref), clone (copy), clone2 (copy), v7 (copy), t4 (copy), GameQueryUtil (copy), AudioManager (copy), InExpo (copy), InQuart (copy), Linear (copy), OutExpo (copy), OutQuart (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy), GameWorldUtil (copy)
        default(2.5, InExpo, function(p7) -- line: 85
            -- upvalues: v7 (copy)
            if v7 then
                v7.Volume = p7
            end
        end, 0, 1)
        default(0.25, OutExpo, function(p8) -- line: 90
            -- upvalues: clone2 (copy), t4 (copy)
            for _, child in clone2:GetChildren() do
                if child:IsA("BasePart") then
                    local v11 = t4[child]

                    if v11 then
                        child.Size = v11.size * p8
                        child.Position = v11.origin:Lerp(v11.position, p8)
                        child.Transparency = 0.9 * p8
                    end
                end
            end
        end, 0, 1):Wait()
        default(2, InQuart, function(p9) -- line: 104
            -- upvalues: clone2 (copy), Linear (copy)
            for _, child in clone2:GetChildren() do
                if child:IsA("BasePart") then
                    child.Transparency = Linear(p9, 0.9, -0.8, 1)
                end
            end
        end, 0, 1):Wait()
        task.wait(0.1)
        default(0.1, OutQuart, function(p10) -- line: 112
            -- upvalues: clone2 (copy), Linear (copy)
            for _, child in clone2:GetChildren() do
                if child:IsA("BasePart") then
                    child.Transparency = Linear(p10, 0.1, -0.1, 1)
                end
            end
        end, 0, 1):Wait()

        if v7 ~= nil then
            v7:Destroy()
        end

        clone:Destroy()

        if not v6 then
            return nil
        end

        local clone3 = ReplicatedStorage.Assets.Effects.SmallIceBreakEffect:Clone()

        v5:GiveTask(clone3)
        clone3.Position = p6.Position
        clone3.Transparency = 1
        clone3.CanCollide = false
        GameQueryUtil:setQueryIgnored(clone3, true)
        clone3.Parent = Workspace
        EffectUtil:playEffects({
            clone3
        }, nil, {
            destroyAfterSec = 0.75
        })
        v5:GiveTask(AudioManager:playAudio(GameSound.WINTER_BOSS_ICE_BREAK, {
            rollOffMaxDistance = 150,
            position = p6.Position
        }))

        for _, child in clone2:GetChildren() do
            if child:IsA("BasePart") then
                child.Anchored = false

                local v12 = GameWorldUtil.randomUnitVector(Vector3.new(0, 1, 0), 0.5235987755982988) * (child.AssemblyMass * 70)

                child:ApplyImpulse(v12)
                child:ApplyAngularImpulse(v12 * 0.5)
            end
        end
    end)

    v5:GiveTask(function() -- line: 152
        -- upvalues: v6 (ref), v10 (copy)
        v6 = false
        v10:cancel()
    end)
    task.delay(6, function() -- line: 156
        -- upvalues: v5 (copy)
        v5:DoCleaning()
    end)

    return v5
end

return self
