-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, MathExtras, AudioManager = out.AudioCategory, out.MathExtras, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, Linear = v1.InQuad, v1.Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local t1 = { "arm", "leg", "hand", "foot" }

local function isLimbPart(p1) -- line: 27
    -- upvalues: t1 (copy)
    local v2 = string.lower(p1.Name)

    for v3, v4 in t1 do
        local _ = v3 - 1

        if string.find(v2, v4) ~= nil then
            return true
        end
    end

    return false
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 73
        return "BeeStingKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 79
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p2, p3) -- line: 83
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p2, p3)
    KillEffect.setPlayDefaultKillEffect(p2, false)
end

function self.onKill(p4, _, p6, _) -- line: 87
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), MathExtras (copy), AudioManager (copy), InQuad (copy), Linear (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), CFrameUtil (copy), GameSound (copy), MathUtil (copy), KillEffect (copy), isLimbPart (copy)
    local v7 = Maid.new()

    p6.Archivable = true

    local clone = p6:Clone()
    local HumanoidRootPart = clone.HumanoidRootPart

    HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    v7:GiveTask(clone)

    local v8 = false
    local v9 = task.delay(30, function() -- line: 97
        -- upvalues: v7 (copy), v8 (ref)
        v8 = true
        v7:Destroy()
    end)

    v7:GiveTask(function() -- line: 101
        -- upvalues: v8 (ref), v9 (copy)
        if not v8 then
            task.cancel(v9)
        end
    end)

    local _DamageHighlight_ = clone:FindFirstChild("_DamageHighlight_")

    if _DamageHighlight_ then
        _DamageHighlight_:Destroy()
    end

    KillEffect.hideCharacter(p4, p6)

    local v10 = AudioManager:playAudioPlayer(GameSound.ANGRY_BEE, {
        volumeMultiplier = 2,
        rollOffMaxDistance = 80,
        looped = true,
        parent = HumanoidRootPart,
        category = AudioCategory.COSMETICS
    })

    v7:GiveTask(v10)

    local v11 = false
    local v12 = clone.PrimaryPart.Position + Vector3.new(0, 0, 0)
    local n1 = 0
    local v13 = false

    while true do
        if v13 then
            n1 += 1
        else
            v13 = true
        end

        if n1 < 5 then
            local v14 = n1 / 5 * 3.141592653589793 * 2
            local v17 = v12 + Vector3.new(math.cos(v14) * 8, 3, math.sin(v14) * 8)
            local clone = ReplicatedStorage.Assets.Effects.KillEffectBee:Clone()

            clone:PivotTo(CFrame.lookAt(v17, v12))
            clone.Parent = Workspace
            v7:GiveTask(clone)
            v7:GiveTask((task.spawn(function() -- line: 165
                -- upvalues: v7 (copy), v10 (copy), v11 (ref), v12 (copy), v17 (copy), clone (copy), MathExtras (copy), InQuad (copy), Linear (copy), RunService (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), MathUtil (copy)
                local AnimationController = clone:FindFirstChildOfClass("AnimationController")

                if AnimationController ~= nil then
                    local track = AnimationController:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.BEE_FLAP))

                    track.Looped = true
                    track:Play()
                end

                local v20 = v12 + Vector3.new(0, MathUtil.randomFloatMaxInclusive(0, 1), 0)
                local v21 = true
                local n2 = 0
                local v22 = false

                while true do
                    if v22 then
                        n2 += 1
                    else
                        v22 = true
                    end

                    if not (n2 < 10) then
                        break
                    end

                    local v26 = (if v21 then v17 else v20) + Vector3.new(MathUtil.randomFloatMaxInclusive(0, 0.4), MathUtil.randomFloatMaxInclusive(0, 0.4), MathUtil.randomFloatMaxInclusive(0, 0.4))
                    local v29 = (if v21 then v20 else v17) + Vector3.new(0, MathUtil.randomFloatMaxInclusive(0, 0.3, true), 0)

                    default(if v21 then MathUtil.randomFloatMaxInclusive(0.3, 0.4) else MathUtil.randomFloatMaxInclusive(0.4, 0.5), InQuad, function(p8) -- line: 200
                        -- upvalues: v26 (copy), v29 (copy), clone (copy)
                        local v31 = v26:Lerp(v29, p8)
                        local Unit = (v29 - v26).Unit

                        clone:PivotTo(CFrame.new(v31, v29 + Unit))
                    end, 0, 1):Play():Wait()
                    v21 = not v21
                end

                if not v11 then
                    v11 = true

                    local Volume = v10.Volume
                    local n3 = 0
                    local connection

                    connection = RunService.Heartbeat:Connect(function(p9) -- line: 131
                        -- upvalues: Volume (copy), n3 (ref), connection (ref), v10 (copy), MathExtras (copy)
                        n3 += p9

                        local v33 = math.clamp(n3 / 2, 0, 1)

                        v10.Volume = MathExtras:lerp(Volume, 0, v33)

                        if not (v33 >= 1) then
                            return
                        end

                        connection:Disconnect()
                        v10:Stop()
                    end)
                    v7:GiveTask(connection)
                end

                local Position = clone:GetPivot().Position
                local v36 = Position + Vector3.new(MathUtil.randomFloatMaxInclusive(-5, 5), MathUtil.randomFloatMaxInclusive(30, 38), MathUtil.randomFloatMaxInclusive(-5, 5))
                local v37 = MathUtil.randomFloatMaxInclusive(3, 4)
                local Unit = (v36 - Position).Unit

                default(v37, Linear, function(p10) -- line: 218
                    -- upvalues: Position (copy), v36 (copy), v37 (copy), Unit (copy), clone (copy)
                    local v38 = Position:Lerp(v36, p10)
                    local v40 = Unit * (p10 * v37 * 10)

                    clone:PivotTo(CFrame.new(v38, v36 + v40))
                end):Play():Wait()
                clone:Destroy()
            end)))
            continue
        end

        break
    end

    v7:GiveTask((task.spawn(function() -- line: 231
        -- upvalues: v7 (copy), clone (copy), HumanoidRootPart (copy), RuntimeLib (copy), AudioCategory (copy), MathExtras (copy), AudioManager (copy), Linear (copy), RunService (copy), default (copy), CFrameUtil (copy), GameSound (copy), MathUtil (copy), isLimbPart (copy)
        task.wait(2)
        v7:GiveTask((AudioManager:playAudio(GameSound.BED_INFLATE_SOUND, {
            volumeMultiplier = 1,
            playbackSpeedMultiplier = 2,
            rollOffMaxDistance = 80,
            parent = HumanoidRootPart
        })))

        local Descendants = clone:GetDescendants()
        local t5 = {}

        local function v42(p11) -- line: 245
            -- upvalues: t5 (copy), isLimbPart (copy)
            if not p11:IsA("BasePart") then
                return nil
            end

            p11.CanCollide = false
            p11.CanQuery = false
            p11.CanTouch = false
            table.insert(t5, {
                part = p11,
                originalSize = p11.Size,
                isLimb = isLimbPart(p11)
            })
        end

        for v43, v44 in Descendants do
            v42(v44, v43 - 1, Descendants)
        end

        local v45 = default(3, Linear, function(p12) -- line: 262
            -- upvalues: t5 (copy), MathExtras (copy)
            local function v46(p13) -- line: 263
                -- upvalues: p12 (copy), MathExtras (copy)
                local v47 = if p13.isLimb then 2.05 else 2.4
                local v48 = MathExtras:lerp(p13.originalSize.X, p13.originalSize.X * 2.4, p12)
                local v49 = MathExtras:lerp(p13.originalSize.Z, p13.originalSize.Z * v47, p12)

                p13.part.Size = Vector3.new(v48, p13.originalSize.Y, v49)
            end

            for v50, v51 in t5 do
                v46(v51, v50 - 1, t5)
            end
        end, 0, 1)

        v45:Play()
        v7:GiveTask(function() -- line: 274
            -- upvalues: v45 (copy)
            v45:Cancel()
        end)

        local v52 = RuntimeLib.Promise.new(function() -- line: 277
            -- upvalues: v7 (copy), clone (copy), HumanoidRootPart (copy), AudioCategory (copy), AudioManager (copy), RunService (copy), CFrameUtil (copy), GameSound (copy), MathUtil (copy)
            task.wait(3.5)

            local v56 = Vector3.new(MathUtil.randomFloatMaxInclusive(1, 3.5), MathUtil.randomFloatMaxInclusive(1, 3.5), (MathUtil.randomFloatMaxInclusive(1, 3.5)))
            local connection = RunService.Heartbeat:Connect(function(p14) -- line: 285
                -- upvalues: v56 (copy), clone (copy)
                local PrimaryPart = clone.PrimaryPart

                if PrimaryPart then
                    PrimaryPart.CFrame *= CFrame.Angles(v56.X * p14, v56.Y * p14, v56.Z * p14)
                end
            end)

            v7:GiveTask(function() -- line: 293
                -- upvalues: connection (copy)
                connection:Disconnect()
            end)

            local v57 = AudioManager:playAudioPlayer(GameSound.WIND_LOOP, {
                volumeMultiplier = 1,
                rollOffMaxDistance = 80,
                looped = true,
                parent = HumanoidRootPart,
                category = AudioCategory.COSMETICS
            })
            local n4 = 1
            local connection2

            connection2 = RunService.Heartbeat:Connect(function(p15) -- line: 306
                -- upvalues: v57 (copy), n4 (ref), connection2 (ref)
                n4 -= p15 / 5
                v57.Volume = n4

                if not (n4 <= 0) then
                    return
                end

                connection2:Disconnect()
                v57:Stop()
                v57:Destroy()
            end)
            v7:GiveTask(v57)
            v7:GiveTask(connection2)

            local connection3 = RunService.Heartbeat:Connect(function(p16) -- line: 318
                -- upvalues: clone (copy), CFrameUtil (copy)
                local PrimaryPart = clone.PrimaryPart

                if not PrimaryPart then
                    return nil
                end

                local PrimaryPartPosition = PrimaryPart.Position
                local v60 = Vector3.new(0, 18 * p16, 0)

                CFrameUtil.setPosition(PrimaryPart, PrimaryPartPosition + v60)
            end)

            v7:GiveTask(function() -- line: 328
                -- upvalues: connection3 (copy)
                connection3:Disconnect()
            end)
        end)

        v7:GiveTask(function() -- line: 332
            -- upvalues: v52 (copy)
            return v52:cancel()
        end)
    end)))

    return v7
end

return self
