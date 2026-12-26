-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutQuad = v2.Linear, v2.OutQuad
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local SingleMotor, Spring = src.SingleMotor, src.Spring
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local v3 = Random.new()
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "ButterflyKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 38
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 42
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), v1 (copy), Linear (copy), OutQuad (copy), SingleMotor (copy), Spring (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), GameSound (copy), KillEffect (copy), v3 (copy)
    local v6 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v6:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Effects.ButterflyConsumeEffect.ParticleAttachment:Clone()

    clone2.Parent = Workspace.Terrain
    v6:GiveTask(clone2)

    local t4 = {}

    for _, descendant in clone2:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            t4[descendant] = v1.copy(descendant.Size.Keypoints)
        end
    end

    AudioManager:playAudio(GameSound.SPIRIT_EFFECT, {
        rollOffMaxDistance = 100,
        position = p6.Position
    })

    local t5 = {}
    local n1 = 0
    local v7 = false

    while true do
        if v7 then
            n1 += 1
        else
            v7 = true
        end

        if n1 < 10 then
            local v11 = p6 * CFrame.new(math.sin(v3:NextNumber(0, 1) * 100) * 5, 0, math.cos(v3:NextNumber(0, 1) * 100) * 5)
            local clone = ReplicatedStorage.Assets.Effects.KillEffectButterfly:Clone()

            clone:PivotTo(CFrame.lookAt(v11.Position, p6.Position))
            clone.Parent = Workspace

            local v12 = make("Attachment", {
                Parent = clone.PrimaryPart
            })
            local v13 = make("Attachment", {
                Parent = Workspace.Terrain
            })
            local v14 = make("LinearVelocity", {
                Parent = clone.PrimaryPart,
                MaxForce = clone.PrimaryPart.AssemblyMass * 10,
                Attachment0 = v12
            })

            make("AlignOrientation", {
                MaxTorque = 5E+07,
                Responsiveness = 3,
                Parent = clone.PrimaryPart,
                Attachment0 = v12,
                Attachment1 = v13
            })

            local clone2 = ReplicatedStorage.Assets.Effects.ButterflyBeam:Clone()

            clone2.Parent = v12
            clone2.Attachment0 = v12
            clone.PrimaryPart.Anchored = false

            local v15 = SingleMotor.new(1)

            v15:onStep(function(p7) -- line: 109
                -- upvalues: clone (copy)
                if clone.PrimaryPart then
                    clone.PrimaryPart.Size = Vector3.new(p7, p7, p7)
                end
            end)
            table.insert(t5, {
                partCount = 1,
                consuming = false,
                instance = clone,
                origin = v11,
                seed = v3:NextNumber(-50000, 50000),
                linearVelocity = v14,
                goalAttachment = v13,
                elapsedTime = n1 * 0.6283185307179586 * 2,
                motor = v15,
                beam = clone2
            })
            continue
        end

        break
    end

    v6:GiveTask(RunService.Heartbeat:Connect(function(p8) -- line: 129
        -- upvalues: p6 (copy), t5 (copy)
        for _, v16 in t5 do
            v16.elapsedTime += p8

            local Pivot = v16.instance:GetPivot()
            local v20 = Vector3.new(math.noise(v16.elapsedTime / 3, v16.seed, 0) * 0.5, math.noise(v16.elapsedTime / 3, 1, -v16.seed) * 0.5, math.noise(v16.elapsedTime / 3, 0, v16.seed * 2) * 0.5)
            local v27 = (p6.Position + Vector3.new(math.sin(v16.elapsedTime * 0.5) * 6, math.sin(v16.elapsedTime + v16.seed) * 3, math.cos(v16.elapsedTime * 0.5) * 6) - Pivot.Position).Unit * -0.3
            local Position2 = p6.Position
            local PivotPosition = Pivot.Position
            local v28 = v20 + (if (Position2 - Vector3.new(0, 1, 0) - PivotPosition).Y > 0 then Vector3.new(0, -0.6, 0) else Vector3.new()) + v27
            local v29 = (Pivot * CFrame.new(0, 0, 3)).Position + v28 - Pivot.Position
            local _CFrame = CFrame
            local PivotPosition2, PivotPosition3 = Pivot.Position, Pivot.Position

            v16.goalAttachment.WorldCFrame = _CFrame.lookAt(PivotPosition2, PivotPosition3 + v28)
            v16.linearVelocity.VectorVelocity = v29.Unit * 4
        end
    end))
    task.delay(1, function() -- line: 159
        -- upvalues: v6 (copy), clone (copy), clone2 (copy), t4 (copy), t5 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), OutQuad (copy), Spring (copy), make (copy), RunService (copy), default (copy), GameSound (copy), v3 (copy)
        local Descendants = clone:GetDescendants()

        local function v30(p9) -- line: 161
            return p9:IsA("BasePart")
        end

        local t7 = {}
        local n2 = 0

        for v31, v32 in Descendants do
            local _ = v31 - 1

            if v32:IsA("BasePart") == true then
                n2 += 1
                t7[n2] = v32
            end
        end

        for _, v33 in t7 do
            v33:BreakJoints()
            v33.Anchored = true
        end

        local v34 = 4 / #t7
        local n3 = -1

        v6:GiveTask(RunService.Heartbeat:Connect(function() -- line: 181
            -- upvalues: t7 (copy), v34 (copy), n3 (ref), clone2 (copy), t4 (copy), t5 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), OutQuad (copy), Spring (copy), make (copy), default (copy), GameSound (copy), v3 (copy)
            if not (os.clock() - n3 >= v34) then
                return
            end

            n3 = os.clock()

            local v35 = #t7
            local v36 = t7[v35]

            t7[v35] = nil

            if v36 == nil then
                return nil
            end

            AudioManager:playAudio(RandomUtil.fromList(GameSound.SPIRITORB_PULL_1, GameSound.SPIRITORB_PULL_2, GameSound.SPIRITORB_PULL_3), {
                position = v36.Position,
                category = AudioCategory.COSMETICS
            })

            local v37 = t5[v3:NextInteger(0, #t5 - 1) + 1]
            local Attachment = v36:FindFirstChildOfClass("Attachment")

            if Attachment == nil then
                Attachment = make("Attachment", {
                    Parent = v36
                })
            end

            v37.beam.Attachment1 = Attachment
            task.spawn(function() -- line: 206
                -- upvalues: v36 (copy), v37 (copy), clone2 (copy), t4 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), OutQuad (copy), Spring (copy), default (copy), GameSound (copy)
                default(0.3, Linear, function(p10) -- line: 207
                    -- upvalues: v36 (copy)
                    v36.CFrame = p10
                end, v36.CFrame, v37.instance:GetPivot())
                task.wait(0.2)

                if v37.instance.PrimaryPart then
                    v37.motor:setGoal(Spring.new(1 + v37.partCount * 0.3, {
                        dampingRatio = 0.8,
                        frequency = 6
                    }))
                    AudioManager:playAudio(RandomUtil.fromList(GameSound.SPIRITORB_ABSORB_1, GameSound.SPIRITORB_ABSORB_2, GameSound.SPIRITORB_ABSORB_2), {
                        position = v36.Position,
                        category = AudioCategory.COSMETICS
                    })
                    clone2.WorldCFrame = v37.instance:GetPivot()

                    for _, child in clone2:GetChildren() do
                        if child:IsA("ParticleEmitter") then
                            local EmitCount = child:GetAttribute("EmitCount")
                            local v38 = t4[child]

                            if v38 ~= nil then
                                local t8 = {}

                                for v39, v40 in pairs(v38) do
                                    table.insert(t8, (NumberSequenceKeypoint.new(v40.Time, v38[v39 - 1 + 1].Value * 0.6, v38[v39 - 1 + 1].Envelope)))
                                end

                                child.Size = NumberSequence.new(t8)
                                child:Emit(EmitCount)
                            end
                        end
                    end

                    v37.partCount += 1
                end

                default(0.1, OutQuad, function(p11) -- line: 242
                    -- upvalues: v36 (copy)
                    v36.Size = p11
                end, v36.Size, (Vector3.new(0, 0, 0))):Wait()
                v36:Destroy()
            end)
        end))
    end)
    v6:GiveTask(function() -- line: 250
        -- upvalues: t5 (copy)
        for _, v42 in t5 do
            v42.instance:Destroy()
            v42.goalAttachment:Destroy()
            v42.motor:destroy()
        end
    end)
    task.delay(7, function() -- line: 257
        -- upvalues: v6 (copy), t5 (copy), OutQuad (copy), default (copy)
        for _, v43 in t5 do
            local function v44(p12) -- line: 259
                -- upvalues: v43 (copy)
                if v43.instance.PrimaryPart then
                    v43.instance.PrimaryPart.Size = p12
                end
            end

            local PrimaryPart = v43.instance.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Size
            end

            if PrimaryPart == nil then
                PrimaryPart = Vector3.new(1, 1, 1)
            end

            default(0.5, OutQuad, v44, PrimaryPart, (Vector3.new()))
        end

        task.wait(0.5)
        v6:DoCleaning()
    end)

    return v6
end

return self
