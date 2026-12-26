-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, GameQueryUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.GameQueryUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InCirc, InExpo, InOutExpo, Linear = v1.InCirc, v1.InExpo, v1.InOutExpo, v1.Linear
local OutCirc, OutExpo, OutQuint = v1.OutCirc, v1.OutExpo, v1.OutQuint
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "JudgementDayKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 42
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 46
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), GameQueryUtil (copy), AudioManager (copy), InCirc (copy), InExpo (copy), InOutExpo (copy), Linear (copy), OutCirc (copy), OutExpo (copy), OutQuint (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), BLOCK_SIZE (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v4 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    v4:GiveTask(clone)
    KillEffect.hideCharacter(p3, p5)
    v4:GiveTask(AudioManager:playAudio(GameSound.GHOST_PILLAR_ERUPT, {
        position = clone:GetPivot().Position,
        category = AudioCategory.COSMETICS
    }))

    local v5 = p6 - p6.LookVector * (BLOCK_SIZE * 4) - Vector3.new(0, 6, 0)
    local v6 = p6 - p6.LookVector * (BLOCK_SIZE * 2)
    local clone2 = ReplicatedStorage.Assets.Misc.GrimReaper:Clone()

    clone2:PivotTo(v5)
    clone2.Parent = Workspace
    clone2.HumanoidRootPart.Anchored = true
    v4:GiveTask(clone2)
    v4:GiveTask(RunService.Heartbeat:Connect(function() -- line: 75
        -- upvalues: clone2 (copy), GameQueryUtil (copy)
        local Descendants = clone2:GetDescendants()

        local function v7(p7) -- line: 77
            -- upvalues: GameQueryUtil (copy)
            if p7:IsA("BasePart") and p7.CanCollide then
                p7.CanCollide = false
                GameQueryUtil:setQueryIgnored(p7, true)
            end
        end

        for v8, v9 in Descendants do
            local _ = v8 - 1

            if v9:IsA("BasePart") and v9.CanCollide then
                v9.CanCollide = false
                GameQueryUtil:setQueryIgnored(v9, true)
            end
        end
    end))
    default(0.5, OutCirc, function(p8) -- line: 87
        -- upvalues: clone2 (copy)
        for v10, descendant in (clone2:GetDescendants()) do
            local _ = v10 - 1

            if descendant:IsA("BasePart") then
                if descendant.Transparency ~= 1 then
                    descendant.Transparency = p8
                end
            elseif descendant:IsA("ParticleEmitter") then
                descendant.Transparency = NumberSequence.new(p8)
            end
        end
    end, 0.99, 0)
    default(0.25, OutCirc, function(p9) -- line: 103
        -- upvalues: clone2 (copy)
        clone2:PivotTo(p9)
    end, v5, v6)

    local Animator = clone2.Humanoid.Animator
    local v11 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(AnimationType.SCYTHE_SWING))

    if v11 then
        v4:GiveTask(v11)
        v11.Stopped:Connect(function() -- line: 110
            -- upvalues: v4 (copy), Animator (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
            local v12 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(AnimationType.SCYTHE_IDLE), {
                looped = true
            })

            if v12 then
                v4:GiveTask(v12)
            end
        end)
    end

    v4:GiveTask(AudioManager:playAudio(GameSound.SCYTHE_SWING_1))
    clone2["3DClothing"].Model:Destroy()

    local clone3 = ReplicatedStorage.Assets.Misc.ReaperScythe:Clone()
    local Descendants = clone3:GetDescendants()

    local function v13(p10) -- line: 124
        -- upvalues: GameQueryUtil (copy)
        if p10:IsA("BasePart") then
            p10.CanCollide = false
            GameQueryUtil:setQueryIgnored(p10, true)
        end
    end

    for v14, v15 in Descendants do
        local _ = v14 - 1

        if v15:IsA("BasePart") then
            v15.CanCollide = false
            GameQueryUtil:setQueryIgnored(v15, true)
        end
    end

    clone3.Parent = clone2
    v4:GiveTask(clone3)
    clone2:ScaleTo(2)

    local clone4 = ReplicatedStorage.Assets.Misc.GrimReaperSoul.Spirit:Clone()

    clone4.Anchored = true

    local Descendants2 = clone4:GetDescendants()

    local function v16(p11) -- line: 165
        -- upvalues: GameQueryUtil (copy), InExpo (copy), default (copy)
        if p11:IsA("ParticleEmitter") then
            p11.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
            p11.LightInfluence = 1
            default(1, InExpo, function(p12) -- line: 169
                -- upvalues: p11 (copy)
                p11.Transparency = NumberSequence.new(p12)

                return p11.Transparency
            end, 1, 0.5)
        elseif p11:IsA("BasePart") then
            p11.CanCollide = false
            GameQueryUtil:setQueryIgnored(p11, true)
        end
    end

    for v17, v18 in Descendants2 do
        v16(v18, v17 - 1, Descendants2)
    end

    clone4:PivotTo(clone:GetPivot())
    clone4.Parent = Workspace
    EffectUtil:scaleEffect({
        clone4
    }, 2)
    v4:GiveTask(clone4)

    local n1 = 0

    v4:GiveTask((RunService.Heartbeat:Connect(function(p13) -- line: 186
        -- upvalues: clone4 (copy), n1 (ref)
        n1 += p13
        clone4.Position = clone4.Position + Vector3.new(math.sin(n1 * 10) / 15, math.sin(n1 * 5) / 10, math.cos(n1 * 10) / 15)
    end)))
    task.delay(0.5, function() -- line: 193
        -- upvalues: p6 (copy), v4 (copy), clone (copy), v6 (copy), clone2 (copy), clone4 (copy), n1 (ref), AudioCategory (copy), AudioManager (copy), InCirc (copy), InOutExpo (copy), Linear (copy), OutExpo (copy), OutQuint (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), BLOCK_SIZE (copy), GameSound (copy)
        task.delay(0.5, function() -- line: 194
            -- upvalues: v6 (copy), clone2 (copy), InCirc (copy), Linear (copy), default (copy)
            default(0.5, Linear, function(p14) -- line: 195
                -- upvalues: clone2 (copy)
                for v26, descendant in (clone2:GetDescendants()) do
                    local _ = v26 - 1

                    if descendant:IsA("BasePart") then
                        if descendant.Transparency ~= 1 then
                            descendant.Transparency = p14
                        end
                    elseif descendant:IsA("ParticleEmitter") then
                        descendant.Transparency = NumberSequence.new(p14)
                    end
                end
            end, 0, 1)
            default(0.5, InCirc, function(p15) -- line: 211
                -- upvalues: clone2 (copy)
                clone2:PivotTo(p15)
            end, v6, v6 - Vector3.new(0, 3, 0))
        end)

        local v28 = clone2.PrimaryPart.CFrame.LookVector * -2
        local v29 = if v28.Magnitude > 0 then CFrame.Angles(0, -3.141592653589793, 0):VectorToWorldSpace(v28.Unit) else Vector3.new(1, 0, 0)

        clone:BreakJoints()

        local Descendants = clone:GetDescendants()

        local function v30(p16) -- line: 221
            -- upvalues: v29 (copy)
            if not p16:IsA("BasePart") then
                return
            end

            p16.CanCollide = false
            p16.AssemblyLinearVelocity = (v29 + Vector3.new(0, 1, 0)).Unit * Vector3.new(math.random(50, 100), math.random(100, 200), math.random(50, 100))
        end

        for v33, v34 in Descendants do
            v30(v34, v33 - 1, Descendants)
        end

        default(0.7, OutQuint, function(p17) -- line: 234
            -- upvalues: clone (copy)
            local Descendants = clone:GetDescendants()

            local function v35(p18) -- line: 236
                -- upvalues: p17 (copy)
                if p18:IsA("BasePart") and p17 > p18.Transparency or p18:IsA("GuiObject") or p18:IsA("UIStroke") or p18:IsA("Decal") then
                    p18.Transparency = p17
                elseif p18:IsA("ParticleEmitter") then
                    p18.Transparency = NumberSequence.new(p17)
                end
            end

            for v36, v37 in Descendants do
                v35(v37, v36 - 1, Descendants)
            end
        end, 0, 1)
        default(0.7, Linear, function(p19) -- line: 253
            -- upvalues: clone (copy)
            return clone:PivotTo(p19)
        end, clone:GetPivot(), clone:GetPivot() - Vector3.new(0, BLOCK_SIZE * 1, 0))

        local v42 = math.round((math.random())) * 2 - 1

        default(3, InOutExpo, function(p20) -- line: 261
            -- upvalues: clone4 (copy), n1 (ref)
            clone4.Position = p20 + Vector3.new(math.sin(n1 * 10) / 10, math.sin(n1 * 5) / 10, math.cos(n1 * 10) / 10)
        end, clone4.Position, clone4.Position + Vector3.new(0, v42 * BLOCK_SIZE * 5, 0))

        local Descendants2 = clone4:GetDescendants()

        local function v53(p21) -- line: 271
            -- upvalues: Linear (copy), default (copy)
            if p21:IsA("ParticleEmitter") then
                p21.Color = ColorSequence.new(Color3.new(255, 255, 255))
                default(3, Linear, function(p22) -- line: 274
                    -- upvalues: p21 (copy)
                    p21.Transparency = NumberSequence.new(p22)

                    return p21.Transparency
                end, 0.5, 1)
            end
        end

        for v54, v55 in Descendants2 do
            v53(v55, v54 - 1, Descendants2)
        end

        if v42 > 0 then
            v4:GiveTask(AudioManager:playAudio(GameSound.HEAVEN_ASCEND, {
                position = clone4.Position,
                category = AudioCategory.COSMETICS
            }))
            task.spawn(function() -- line: 289
                -- upvalues: p6 (copy), v4 (copy), clone4 (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), BLOCK_SIZE (copy)
                default(1, Linear, function(p23) -- line: 290
                    -- upvalues: clone4 (copy)
                    for v56, descendant in (clone4:GetDescendants()) do
                        local _ = v56 - 1

                        if descendant:IsA("ParticleEmitter") then
                            descendant.Color = ColorSequence.new(p23)
                        end
                    end
                end, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 245, 184))

                local clone = ReplicatedStorage.Assets.Misc.LightBeam:Clone()

                clone.CFrame = p6 + Vector3.new(0, clone.Size.Y / 2 - BLOCK_SIZE, 0)
                clone.Parent = Workspace
                v4:GiveTask(clone)
                default(2, Linear, function(p24) -- line: 307
                    -- upvalues: clone (copy)
                    clone.Transparency = p24
                end, 1, 0.8):Wait()
                default(2, Linear, function(p25) -- line: 311
                    -- upvalues: clone (copy)
                    clone.Transparency = p25
                end, 0.8, 1)
            end)
        else
            local v58 = AudioManager:playAudio(GameSound.ROCK_RUMBLE, {
                playbackSpeedMultiplier = 0.25,
                position = clone4.Position,
                category = AudioCategory.COSMETICS
            })

            v4:GiveTask(v58)

            local v59 = AudioManager:playAudio(GameSound.EVIL_LAUGH, {
                volumeMultiplier = 0.02,
                position = clone4.Position
            })

            v4:GiveTask(v59)
            default(2.5, Linear, function(p26) -- line: 328
                -- upvalues: v58 (copy), v59 (copy)
                local v60 = v58:getAudioPlayer()
                local v61 = v59:getAudioPlayer()

                if not v60 or not v61 then
                    return nil
                end

                v60.Volume = p26
                v61.Volume = p26
            end, 1, 0)
            task.spawn(function() -- line: 337
                -- upvalues: v4 (copy), clone (copy), clone4 (copy), n1 (ref), Linear (copy), OutExpo (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), BLOCK_SIZE (copy)
                local clone2 = ReplicatedStorage.Assets.Misc.MagmaRift:Clone()
                local Position = clone:GetPivot().Position
                local v63 = Vector3.new(0, clone.Humanoid.HipHeight + clone2[1].Size.Y, 0)

                clone2:PivotTo(CFrame.new(Position - v63))

                local Descendants = clone2:GetDescendants()

                local function v64(p27) -- line: 344
                    if p27:IsA("BasePart") then
                        p27.Transparency = 1
                    end
                end

                for v65, v66 in Descendants do
                    local _ = v65 - 1

                    if v66:IsA("BasePart") then
                        v66.Transparency = 1
                    end
                end

                clone2.Parent = Workspace
                v4:GiveTask(clone2)
                task.spawn(function() -- line: 354
                    -- upvalues: clone2 (copy), n1 (ref), Linear (copy), OutExpo (copy), default (copy), BLOCK_SIZE (copy)
                    local n2 = 1
                    local v67 = false

                    while true do
                        if v67 then
                            n2 += 1
                        else
                            v67 = true
                        end

                        if n2 <= 3 then
                            local v68 = clone2[tostring(n2)]

                            default(0.25, OutExpo, function(p28) -- line: 368
                                -- upvalues: v68 (copy)
                                v68.Transparency = p28
                            end, 1, 0)
                            default(0.5, Linear, function(p29) -- line: 371
                                -- upvalues: v68 (copy), clone2 (copy), n1 (ref)
                                v68.Position = p29
                                clone2:PivotTo(clone2:GetPivot() + Vector3.new(0, math.sin(n1 * 50) / 10, 0))
                            end, v68.Position - Vector3.new(0, BLOCK_SIZE, 0), v68.Position)
                            task.wait(0.5)
                            continue
                        end

                        break
                    end

                    task.wait(1)

                    local Descendants = clone2:GetDescendants()

                    local function v73(p30) -- line: 386
                        -- upvalues: Linear (copy), default (copy)
                        default(0.5, Linear, function(p31) -- line: 387
                            -- upvalues: p30 (copy)
                            if p30:IsA("BasePart") then
                                p30.Transparency = p31
                            elseif p30:IsA("ParticleEmitter") then
                                p30.Transparency = NumberSequence.new(p31)
                            end
                        end, 0, 1)
                    end

                    for v74, v75 in Descendants do
                        local _ = v74 - 1

                        default(0.5, Linear, function(p32) -- line: 387
                            -- upvalues: v75 (copy)
                            if v75:IsA("BasePart") then
                                v75.Transparency = p32
                            elseif v75:IsA("ParticleEmitter") then
                                v75.Transparency = NumberSequence.new(p32)
                            end
                        end, 0, 1)
                    end
                end)
                default(1, Linear, function(p33) -- line: 399
                    -- upvalues: clone4 (copy)
                    for v76, descendant in (clone4:GetDescendants()) do
                        local _ = v76 - 1

                        if descendant:IsA("ParticleEmitter") then
                            descendant.Color = ColorSequence.new(p33)
                        end
                    end
                end, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 100, 100))
            end)
        end
    end)
    default(1, Linear, function(p34) -- line: 432
        -- upvalues: clone4 (copy)
        for v77, descendant in (clone4:GetDescendants()) do
            local _ = v77 - 1

            if descendant:IsA("ParticleEmitter") then
                descendant.LightInfluence = p34
            end
        end
    end, 0, 20)
    task.delay(6, function() -- line: 443
        -- upvalues: v4 (copy)
        v4:DoCleaning()
    end)

    return v4
end

return self
