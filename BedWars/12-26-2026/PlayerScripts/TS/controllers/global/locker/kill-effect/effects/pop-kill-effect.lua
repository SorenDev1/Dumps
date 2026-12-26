-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local OutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local t1 = { "arm", "leg", "hand", "foot" }

local function isLimbPart(p1) -- line: 28
    -- upvalues: t1 (copy)
    local v1 = string.lower(p1.Name)

    for v2, v3 in t1 do
        local _ = v2 - 1

        if string.find(v1, v3) ~= nil then
            return true
        end
    end

    return false
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 49
        return "PopKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 55
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p2, p3) -- line: 59
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p2, p3)
    KillEffect.setPlayDefaultKillEffect(p2, false)
end

function self.onKill(p4, _, p6, p7) -- line: 63
    -- upvalues: AudioManager (copy), OutQuad (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy), isLimbPart (copy)
    local v6 = Maid.new()

    p6.Archivable = true

    local clone = p6:Clone()

    clone.Name = "PopKillEffectCharacterClone"
    clone:PivotTo(p7)
    clone.Parent = Workspace
    v6:GiveTask(clone)

    if clone.PrimaryPart then
        KillEffect.hideCharacter(p4, p6)

        local Position = p7.Position
        local v7 = AudioManager:playAudio(GameSound.BED_INFLATE_SOUND, {
            position = Position
        })

        if v7 then
            v6:GiveTask(function() -- line: 81
                -- upvalues: v7 (copy)
                return v7:Destroy()
            end)
        end

        local Pivot = clone:GetPivot()
        local t5 = {}
        local n1 = 1e999
        local Descendants = clone:GetDescendants()

        local function v8(p8) -- line: 89
            -- upvalues: Pivot (copy), t5 (copy), n1 (ref), isLimbPart (copy)
            if not p8:IsA("BasePart") then
                return
            end

            p8.Anchored = true
            p8.CanCollide = false
            p8.CanQuery = false
            p8.CanTouch = false

            local v9 = Pivot:ToObjectSpace(p8.CFrame)

            t5[p8] = {
                initialSize = p8.Size,
                initialLocalCFrame = v9,
                isLimb = isLimbPart(p8)
            }

            local v10 = v9.Position.Y - p8.Size.Y / 2

            if v10 < n1 then
                n1 = v10
            end
        end

        for v11, v12 in Descendants do
            v8(v12, v11 - 1, Descendants)
        end

        local n2 = 0
        local connection = RunService.Heartbeat:Connect(function(p9) -- line: 114
            -- upvalues: p7 (copy), Pivot (copy), t5 (copy), n1 (ref), n2 (ref), OutQuad (copy)
            n2 += p9

            local v14 = math.min(1, n2 / 3)
            local v16 = OutQuad(math.min(n2, 3), 0, 1, 3)
            local v17 = math.lerp(1, 2.200000047683716, v16)
            local v18 = math.lerp(1, 1.7999999523162842, v16)
            local v19 = math.lerp(1, 2.200000047683716, v16)
            local v20 = math.lerp(1, 1.8, v16)
            local v21 = if n1 < 0 then (v18 - 1) * -n1 else 0
            local v22 = math.lerp(0, 0.25, v14) + v21
            local v25 = math.pow(v14, 2.2) * math.lerp(1, 0.82, (math.pow(v14, 2.4)))
            local v26 = math.lerp(2.2, 22, v25)
            local v27 = math.lerp(0.042, 0.24, v25)
            local v28 = math.lerp(0.0020943951023931952, 0.01832595714594046, v25)
            local v29 = n2
            local v41 = CFrame.new(math.sin(v29 * v26 * 1.07) * v27, math.cos(v29 * v26 * 0.93) * v27 * 0.55 + v22, math.sin(v29 * v26 * 0.71 + 1.2) * v27) * CFrame.Angles(math.cos(v29 * v26 * 1.21) * v28 * 0.5, math.sin(v29 * v26 * 0.88) * v28 * 0.5, math.cos(v29 * v26 * 0.76 + 0.5) * v28 * 0.5)

            local function v42(p10, p11) -- line: 134
                -- upvalues: v17 (copy), v18 (copy), v19 (copy), v20 (copy), v41 (copy), p7 (copy), Pivot (copy)
                local v43 = if p10.isLimb then v20 else v19
                local initialLocalCFrame = p10.initialLocalCFrame
                local initialLocalCFramePosition = initialLocalCFrame.Position
                local v47 = Vector3.new(initialLocalCFramePosition.X * v17, initialLocalCFramePosition.Y * v18, initialLocalCFramePosition.Z * v43)
                local v48 = initialLocalCFrame - initialLocalCFrame.Position

                p11.CFrame = p7:ToWorldSpace(v41 * p7:ToObjectSpace((Pivot:ToWorldSpace(CFrame.new(v47) * v48))))
                p11.Size = Vector3.new(p10.initialSize.X * v17, p10.initialSize.Y * v18, p10.initialSize.Z * v43)
            end

            for v54, v55 in t5 do
                v42(v55, v54, t5)
            end
        end)

        v6:GiveTask(function() -- line: 150
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end)
        task.delay(2.7, function() -- line: 153
            -- upvalues: Position (copy), v7 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            if v7 ~= nil then
                v7:Stop()
            end

            AudioManager:playAudio(GameSound.BED_POP_SOUND, {
                position = Position
            })

            local clone = ReplicatedStorage.Assets.Effects.BedPopExplosion:Clone()

            clone.Parent = Workspace
            clone.CFrame = CFrame.new(Position)
            EffectUtil:playEffects({
                clone
            }, nil, {
                sizeMultiplier = 2,
                destroyAfterSec = 3
            })
        end)
        task.delay(2.8499999999999996, function() -- line: 169
            -- upvalues: clone (copy), connection (copy)
            connection:Disconnect()
            clone:Destroy()
        end)
        task.delay(6, function() -- line: 173
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end)
    end

    return v6
end

return self
