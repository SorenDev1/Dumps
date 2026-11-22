-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local OutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController

local function getRootCFrame(p1) -- line: 32
    if p1:IsA("Model") then
        return p1:GetPivot()
    end

    if p1:IsA("BasePart") then
        return p1.CFrame
    end

    error("[PopBreakEffect] Root must be Model or BasePart")
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "PopBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 51
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p2) -- line: 55
    -- upvalues: Maid (copy), BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p2, BedBreakEffectType.POP)
    p2.Name = "PopBreakEffectController"
    p2.tweenMaid = Maid.new()
end

function self.KnitStart(p3) -- line: 60
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p3)
end

function self.onBedBreak(p4, _, p6, p7, p8) -- line: 63
    task.spawn(function() -- line: 64
        -- upvalues: p4 (copy), p6 (copy), p7 (copy), p8 (copy)
        p4:createEffect(p6, p8, p7)
    end)
end

function self.createEffect(p9, p10, p11, p12) -- line: 68
    -- upvalues: AudioManager (copy), KnitClient (copy), OutQuad (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local v3 = true

    p9.maid:GiveTask(function() -- line: 70
        -- upvalues: v3 (ref)
        v3 = false
    end)
    p9.maid:GiveTask(p9.tweenMaid)

    local v4 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p12)

    if v4 then
        v4.Name = "BedBreakEffectBedClone"
        v4:PivotTo(p10)
        v4.Parent = Workspace
        p9.maid:GiveTask(v4)

        local v5 = AudioManager:playAudio(GameSound.BED_INFLATE_SOUND, {
            position = p11
        })

        if v5 then
            p9.tweenMaid:GiveTask(function() -- line: 96
                -- upvalues: v5 (copy)
                return v5:Destroy()
            end)
        end

        local Root = v4:FindFirstChild("Root")

        if Root then
            local v6

            if Root:IsA("Model") then
                v6 = Root:GetPivot()
            elseif Root:IsA("BasePart") then
                v6 = Root.CFrame
            else
                error("[PopBreakEffect] Root must be Model or BasePart")
            end

            local t4 = {}
            local Children = Root:GetChildren()

            for v7, v8 in Children do
                local _ = v7 - 1

                if v8:IsA("BasePart") then
                    t4[v8] = {
                        initialSize = v8.Size,
                        initialLocalCFrame = v6:ToObjectSpace(v8.CFrame)
                    }
                end
            end

            local n1 = 0
            local connection = RunService.Heartbeat:Connect(function(p13) -- line: 123
                -- upvalues: p10 (copy), t4 (copy), v6 (ref), n1 (ref), OutQuad (copy)
                n1 += p13

                local v10 = math.min(1, n1 / 3)
                local v12 = OutQuad(math.min(n1, 3), 0, 1, 3)
                local v13 = math.lerp(1, 1.5, v12)
                local v14 = math.lerp(1, 3.5, v12)
                local v15 = math.lerp(1, 1.5, v12)
                local v16 = math.lerp(0, 0.5, v10)
                local v19 = math.pow(v10, 2.2) * math.lerp(1, 0.82, (math.pow(v10, 2.4)))
                local v20 = math.lerp(2.2, 22, v19)
                local v21 = math.lerp(0.042, 0.24, v19)
                local v22 = math.lerp(0.0020943951023931952, 0.01832595714594046, v19)
                local v23 = n1
                local v35 = CFrame.new(math.sin(v23 * v20 * 1.07) * v21, math.cos(v23 * v20 * 0.93) * v21 * 0.55 + v16, math.sin(v23 * v20 * 0.71 + 1.2) * v21) * CFrame.Angles(math.cos(v23 * v20 * 1.21) * v22 * 0.5, math.sin(v23 * v20 * 0.88) * v22 * 0.5, math.cos(v23 * v20 * 0.76 + 0.5) * v22 * 0.5)

                local function v36(p14, p15) -- line: 142
                    -- upvalues: v13 (copy), v14 (copy), v15 (copy), v35 (copy), p10 (copy), v6 (ref)
                    local initialLocalCFrame = p14.initialLocalCFrame
                    local initialLocalCFramePosition = initialLocalCFrame.Position
                    local v40 = Vector3.new(initialLocalCFramePosition.X * v13, initialLocalCFramePosition.Y * v14, initialLocalCFramePosition.Z * v15)
                    local v41 = initialLocalCFrame - initialLocalCFrame.Position

                    p15.CFrame = p10:ToWorldSpace(v35 * p10:ToObjectSpace((v6:ToWorldSpace(CFrame.new(v40) * v41))))
                    p15.Size = Vector3.new(p14.initialSize.X * v13, p14.initialSize.Y * v14, p14.initialSize.Z * v15)
                end

                for v47, v48 in t4 do
                    v36(v48, v47, t4)
                end
            end)

            p9.tweenMaid:GiveTask(connection)
            task.delay(2.7, function() -- line: 159
                -- upvalues: p11 (copy), v5 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                if v5 ~= nil then
                    v5:Stop()
                end

                AudioManager:playAudio(GameSound.BED_POP_SOUND, {
                    position = p11
                })

                local clone = ReplicatedStorage.Assets.Effects.BedPopExplosion:Clone()

                clone.Parent = Workspace
                clone.CFrame = CFrame.new(p11)
                EffectUtil:playEffects({
                    clone
                }, nil, {
                    sizeMultiplier = 2,
                    destroyAfterSec = 3
                })
            end)
            task.wait(2.8499999999999996)
            connection:Disconnect()
            v4:Destroy()
            p9.maid:GiveTask(task.spawn(function() -- line: 181
                -- upvalues: p9 (copy)
                task.wait(10)
                p9.tweenMaid:DoCleaning()
                p9.maid:DoCleaning()
            end))

            return
        end

        v4:Destroy()
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
