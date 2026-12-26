-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutBounce, OutQuad, OutSine = v1.Linear, v1.OutBounce, v1.OutQuad, v1.OutSine
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "GravestoneKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 34
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, p4, p5, p6) -- line: 38
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), Linear (copy), OutBounce (copy), OutQuad (copy), OutSine (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), GameSound (copy), KillEffect (copy)
    local v4 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v4:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Misc.Gravestone:Clone()

    v4:GiveTask(clone2)

    local clone3 = ReplicatedStorage.Assets.Effects.GroundShakeParticles:Clone()

    v4:GiveTask(clone3)

    local clone4 = ReplicatedStorage.Assets.Effects.OilPart:Clone()

    v4:GiveTask(clone4)

    local clone5 = ReplicatedStorage.Assets.Effects.GroundShakeParticles:Clone()

    v4:GiveTask(clone5)

    local v5 = RuntimeLib.Promise.new(function() -- line: 56
        -- upvalues: p4 (copy), p6 (copy), v4 (copy), clone (copy), clone2 (copy), clone3 (copy), clone4 (copy), clone5 (copy), RuntimeLib (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), Linear (copy), OutBounce (copy), OutQuad (copy), OutSine (copy), RunService (copy), Workspace (copy), default (copy), GameSound (copy)
        task.wait(0.1)

        local GHOST_PILLAR_ERUPT = GameSound.GHOST_PILLAR_ERUPT
        local t4 = {
            position = clone:GetPivot().Position,
            category = AudioCategory.COSMETICS
        }
        local t5 = {}

        v4:GiveTask(AudioManager:playAudio(GHOST_PILLAR_ERUPT, t4))
        default(0.3, OutBounce, function(p7) -- line: 64
            -- upvalues: p6 (copy), clone (copy), Linear (copy)
            local v6 = Linear(p7, 0, 90, 1)

            clone:PivotTo(p6 * CFrame.Angles(math.rad(v6), 0, 0))
        end, 0, 1):Wait()

        local v7 = CFrame.new(0, -3.5, 0)
        local v8 = CFrame.Angles(0, 1.5707963267948966, 0)
        local v9 = p6 * v7 * v8

        clone3.Parent = Workspace
        clone3.CFrame = v9
        GameQueryUtil:setQueryIgnored(clone3, true)
        clone4.Parent = Workspace
        clone4.Color = Color3.fromRGB(77, 59, 43)
        clone4.CFrame = v9 * CFrame.new(0, 0.5, 0)
        clone4.Size = Vector3.new(0.1, 0.1, 0.1)
        GameQueryUtil:setQueryIgnored(clone4, true)
        RuntimeLib.Promise.new(function() -- line: 85
            -- upvalues: clone4 (copy), Linear (copy), OutQuad (copy), default (copy)
            default(0.15, OutQuad, function(p8) -- line: 87
                -- upvalues: clone4 (copy), Linear (copy)
                clone4.Size = (Vector3.new(0, 0, 0)):Lerp(Vector3.new(6.5, 0.1, 3), Linear(p8, 0, 1, 1))
            end, 0, 1):Wait()
            task.wait(0.35)
            default(0.1, OutQuad, function(p9) -- line: 92
                -- upvalues: clone4 (copy), Linear (copy)
                clone4.Size = (Vector3.new(0.1, 0.1, 0.1)):Lerp(Vector3.new(6.5, 0.1, 3), Linear(p9, 1, -1, 1))
            end, 0, 1):Wait()
            clone4.Transparency = 1
        end)

        local v11 = false

        default(0.3, Linear, function(p10) -- line: 99
            -- upvalues: v11 (ref), p6 (copy), clone (copy), clone3 (copy)
            if p10 > 0.3 and v11 == false then
                v11 = true
                clone3.ParticleEmitter:Emit(20)
            end

            clone:PivotTo(p6:Lerp(p6 - Vector3.new(0, 6, 0), p10) * CFrame.Angles(1.5707963267948966, 0, 0))
        end, 0, 1):Wait()
        v4:GiveTask(AudioManager:playAudio(GameSound.TURN_TO_STONE, {
            position = clone:GetPivot().Position,
            category = AudioCategory.COSMETICS
        }))
        clone5.Parent = Workspace
        GameQueryUtil:setQueryIgnored(clone5, true)
        clone5.Size = Vector3.new(1, 1, 3)
        clone5.ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(166, 166, 166))
        clone5.ParticleEmitter.Enabled = true
        clone5.ParticleEmitter.LockedToPart = true

        local v13 = CFrame.new(0, -3.5, 3)
        local v14 = CFrame.Angles(0, 1.5707963267948966, 0)

        clone5.CFrame = p6 * v13 * v14

        local v15 = p6 * CFrame.new(0, -1.5, 3)
        local v16 = v15 * CFrame.new(0, -4, 0)

        clone2:PivotTo(v16)
        clone2.Parent = Workspace
        clone2.Root.GravestoneModel.Gravestone.SurfaceGui.GravestoneText.Text = p4.DisplayName
        GameQueryUtil:setQueryIgnored(clone2, true)
        t5[1] = 0
        v4:GiveTask((RunService.Heartbeat:Connect(function(p11) -- line: 136
            -- upvalues: t5 (copy), p6 (copy), clone5 (copy)
            t5[1] += p11

            local v17 = CFrame.new(0, -3.5, 3)
            local v18 = CFrame.Angles(0, 1.5707963267948966, 0)
            local v19 = CFrame.new(math.noise(-t5[1] * 20, -t5[1] * 20) * 0.15, 0, math.noise((t5[1] + t5[1]) * 20) * 0.15)

            clone5.CFrame = p6 * v17 * v18 * v19
        end)))
        task.wait(0.6)

        local v20 = AudioManager:playAudio(GameSound.ROCK_RUMBLE, {
            looped = true,
            fadeOutTime = 1.75,
            position = clone4.Position,
            category = AudioCategory.COSMETICS
        })

        v4:GiveTask(v20)
        default(1.5, OutSine, function(p12) -- line: 154
            -- upvalues: v15 (copy), v16 (copy), clone2 (copy)
            local v21 = v16:Lerp(v15, p12)
            local v22 = CFrame.new(math.noise(-p12 * 30) * 0.1, 0, math.noise(-p12 * 30, -8888, -p12 * 30) * 0.1)
            local v28 = CFrame.Angles(math.rad(math.noise(-p12 * 30) * 3), math.rad(math.noise(0, 0, (-p12 + -p12) * 30) * 3), (math.rad(math.noise(-p12 * 30, -8888, -p12 * 30) * 3)))

            clone2:PivotTo(v21 * v22 * v28)
        end, 0, 1):Wait()

        if v20 ~= nil then
            v20:Stop()
        end

        if v20 ~= nil then
            v20:Destroy()
        end

        if clone5.ParticleEmitter then
            clone5.ParticleEmitter.Enabled = false
        end
    end)

    v4:GiveTask(function() -- line: 173
        -- upvalues: v5 (copy)
        return v5:cancel()
    end)

    local v29 = RuntimeLib.Promise.delay(7):andThen(function() -- line: 177
        -- upvalues: v4 (copy)
        v4:DoCleaning()
    end)

    v4:GiveTask(function() -- line: 181
        -- upvalues: v29 (copy)
        return v29:cancel()
    end)

    return v4
end

return self
