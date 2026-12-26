-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, MathExtras, AudioManager = out.AudioCategory, out.MathExtras, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InSine, Linear = v1.InSine, v1.Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "PaperKillEffect"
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
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), MathExtras (copy), AudioManager (copy), InSine (copy), Linear (copy), Maid (copy), RunService (copy), Workspace (copy), default (copy), CFrameUtil (copy), GameSound (copy), MathUtil (copy), KillEffect (copy)
    local v4 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    v4:GiveTask(clone)

    local _DamageHighlight_ = clone:FindFirstChild("_DamageHighlight_")

    if _DamageHighlight_ then
        _DamageHighlight_:Destroy()
    end

    KillEffect.hideCharacter(p3, p5)

    local Descendants = clone:GetDescendants()
    local t4 = {}

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("BasePart") then
            v6.CanCollide = false
            v6.CanQuery = false
            v6.CanTouch = false
            table.insert(t4, {
                part = v6,
                originalSize = v6.Size
            })
        end
    end

    local v7 = default(0.25, Linear, function(p7) -- line: 76
        -- upvalues: t4 (copy), MathExtras (copy)
        for v8, v9 in t4 do
            local _ = v8 - 1
            local v10 = MathExtras:lerp(v9.originalSize.Z, 0.1, p7)

            v9.part.Size = Vector3.new(v9.part.Size.X, v9.part.Size.Y, v10)
        end
    end, 0, 1)

    v7:Play()
    v4:GiveTask(function() -- line: 86
        -- upvalues: v7 (copy)
        v7:Cancel()
    end)

    local v11 = RuntimeLib.Promise.new(function() -- line: 89
        -- upvalues: p6 (copy), v4 (copy), clone (copy), AudioCategory (copy), AudioManager (copy), InSine (copy), RunService (copy), default (copy), CFrameUtil (copy), GameSound (copy), MathUtil (copy)
        task.wait(0.75)

        local v15 = Vector3.new(MathUtil.randomFloatMaxInclusive(1, 3.5, true), MathUtil.randomFloatMaxInclusive(1, 3.5, true), (MathUtil.randomFloatMaxInclusive(1, 3.5, true)))
        local connection = RunService.Heartbeat:Connect(function(p8) -- line: 97
            -- upvalues: v15 (copy), clone (copy)
            local PrimaryPart = clone.PrimaryPart

            if PrimaryPart then
                PrimaryPart.CFrame *= CFrame.Angles(v15.X * p8, v15.Y * p8, v15.Z * p8)
            end
        end)

        v4:GiveTask(function() -- line: 105
            -- upvalues: connection (copy)
            connection:Disconnect()
        end)

        local v16 = AudioManager:playAudioPlayer(GameSound.WIND_LOOP, {
            volumeMultiplier = 1,
            looped = true,
            parent = clone,
            position = clone:GetPivot().Position,
            category = AudioCategory.COSMETICS
        })
        local n1 = 1
        local connection2

        connection2 = RunService.Heartbeat:Connect(function(p9) -- line: 118
            -- upvalues: v16 (copy), n1 (ref), connection2 (ref)
            n1 -= p9 / 5
            v16.Volume = n1

            if not (n1 <= 0) then
                return
            end

            connection2:Disconnect()
            v16:Stop()
            v16:Destroy()
        end)
        v4:GiveTask(v16)
        v4:GiveTask(connection2)

        local Position = p6.Position
        local v18 = MathUtil.randomFloatMaxInclusive(80, 100, true)
        local v19 = MathUtil.randomFloatMaxInclusive(80, 100, true)
        local v20 = MathUtil.randomFloatMaxInclusive(200, 210, false)
        local v21 = p6.Position + Vector3.new(v18, v20, v19)
        local v22 = default(17, InSine, function(p10) -- line: 138
            -- upvalues: Position (copy), v21 (copy), clone (copy), CFrameUtil (copy)
            local v23 = Position:Lerp(v21, p10)

            if clone.PrimaryPart then
                CFrameUtil.setPosition(clone.PrimaryPart, v23)
            end
        end, 0, 1)

        v4:GiveTask(function() -- line: 144
            -- upvalues: v22 (copy)
            v22:Cancel()
        end)
        v22:Play():Wait()
    end)

    v4:GiveTask(function() -- line: 149
        -- upvalues: v11 (copy)
        return v11:cancel()
    end)

    return v4
end

return self
