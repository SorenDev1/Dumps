-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local MathExtras, RandomUtil, AudioManager = out.MathExtras, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, Linear = v1.InQuad, v1.Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local t1 = {
    UDim2.fromScale(0, 0),
    UDim2.fromScale(-1, 0),
    UDim2.fromScale(0, -1),
    UDim2.fromScale(-1, -1)
}
local t2 = {
    Color3.fromRGB(71, 245, 125),
    Color3.fromRGB(255, 99, 99),
    Color3.fromRGB(255, 171, 36),
    Color3.fromRGB(71, 166, 255),
    Color3.fromRGB(194, 122, 250),
    Color3.fromRGB(255, 122, 196)
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "ButterflySwarmBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: Maid (copy), BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.BUTTERFLY_SWARM)
    p1.Name = "ButterflySwarmBedBreakEffectController"
    p1.tweenMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, p7) -- line: 55
    task.spawn(function() -- line: 56
        -- upvalues: p3 (copy), p5 (copy), p6 (copy), p7 (copy)
        p3:createEffect(p5, p7, p6)
    end)
end

function self.createEffect(p8, p9, p10, p11) -- line: 60
    -- upvalues: MathExtras (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), Linear (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), GameSound (copy), MathUtil (copy), t1 (copy), t2 (copy)
    local v4 = true

    p8.maid:GiveTask(function() -- line: 62
        -- upvalues: v4 (ref)
        v4 = false
    end)
    p8.maid:GiveTask(p8.tweenMaid)

    local v5 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p11)

    if not v5 then
        return nil
    end

    v5.Name = "BedBreakEffectBedClone"
    v5:PivotTo(p9)

    local Root = v5:FindFirstChild("Root")

    if Root ~= nil then
        local Children = Root:GetChildren()

        local function v6(p12) -- line: 75
            if p12:IsA("BasePart") then
                p12.Transparency = 0.55
            end
        end

        for v7, v8 in Children do
            local _ = v7 - 1

            if v8:IsA("BasePart") then
                v8.Transparency = 0.55
            end
        end
    end

    v5.Parent = Workspace
    p8.maid:GiveTask(v5)

    local clone = ReplicatedStorage.Assets.Effects.BedButterflies:Clone()

    clone:PivotTo(CFrame.new(p10))
    clone.Parent = Workspace
    p8.maid:GiveTask(clone)

    local BedCube = clone.BedCube
    local v9 = BedCube.Position.Y + BedCube.Size.Y / 2
    local v10 = BedCube.Position.Y - BedCube.Size.Y / 2
    local v11 = (v9 + v10) / 2
    local X, Z = BedCube.Size.X, BedCube.Size.Z
    local t6 = {}
    local n1 = 0
    local v12 = false

    while true do
        if v12 then
            n1 += 1
        else
            v12 = true
        end

        if n1 < 20 then
            local v14 = math.floor(n1 / 4)
            local v15 = n1 % 4

            table.insert(t6, (Vector3.new(BedCube.Position.X - X / 2 + X / 4 * (v15 + 0.5), v11 + BedCube.Size.Y / 2, BedCube.Position.Z - Z / 2 + Z / 5 * (v14 + 0.5))))
            continue
        end

        break
    end

    local n2 = 0
    local v20 = false

    while true do
        if v20 then
            n2 += 1
        else
            v20 = true
        end

        if not (n2 < 24) then
            break
        end

        local v21, v22

        if n2 < 4 then
            v21 = BedCube.Position.X - X / 2 + X / 4 * n2
            v22 = BedCube.Position.Z - Z / 2
        elseif n2 < 12 then
            v21 = BedCube.Position.X + X / 2
            v22 = BedCube.Position.Z - Z / 2 + Z / 8 * (n2 - 4)
        elseif n2 < 16 then
            v21 = BedCube.Position.X + X / 2 - X / 4 * (n2 - 4 - 8)
            v22 = BedCube.Position.Z + Z / 2
        else
            v21 = BedCube.Position.X - X / 2
            v22 = BedCube.Position.Z + Z / 2 - Z / 8 * (n2 - 8 - 8)
        end

        table.insert(t6, (Vector3.new(v21, v11, v22)))
        table.insert(t6, (Vector3.new(v21, v10 - 1, v22)))
    end

    local t7 = {}

    for v26, v27 in t6 do
        local v28 = v27
        local _ = v26 - 1

        p8.maid:GiveTask(task.spawn(function() -- line: 167
            -- upvalues: p8 (copy), clone (copy), t7 (copy), v28 (ref), RandomUtil (copy), ReplicatedStorage (copy), MathUtil (copy), t2 (copy)
            local clone2 = ReplicatedStorage.Assets.Effects.BedButterfly:Clone()
            local BillboardGui = clone2:FindFirstChild("BillboardGui")

            if not BillboardGui then
                return nil
            end

            local ImageLabel = BillboardGui:FindFirstChild("ImageLabel")

            if not ImageLabel then
                return nil
            end

            ImageLabel.ImageColor3 = RandomUtil.fromList(unpack(t2))
            clone2.Parent = clone

            local v31 = v28 + Vector3.new(0, MathUtil.randomFloatMaxInclusive(8, 14), 0)

            clone2:PivotTo(CFrame.new(v31))

            local v34 = Vector3.new(MathUtil.randomFloatMaxInclusive(-0.1, 0.1), MathUtil.randomFloatMaxInclusive(-0.1, 0.1), MathUtil.randomFloatMaxInclusive(-0.1, 0.1))

            v28 += v34
            table.insert(t7, {
                moveProgress = 0,
                part = clone2,
                startPosition = v31,
                endPosition = v28,
                moveDuration = MathUtil.randomFloatMaxInclusive(2.5, 3.5),
                spiralRadius = MathUtil.randomFloatMaxInclusive(9, 14),
                spiralSpeed = MathUtil.randomFloatMaxInclusive(0.5, 1),
                spinProgress = MathUtil.randomFloatMaxInclusive(0, 1),
                animationFrameIndex = math.random(0, 3),
                animationFrameChangeInterval = MathUtil.randomFloatMaxInclusive(0.03, 0.05),
                lastAnimationFrameChangeTime = tick()
            })
            p8.maid:GiveTask(function() -- line: 200
                -- upvalues: clone2 (copy)
                clone2:Destroy()
            end)
        end))
    end

    local clone2 = ReplicatedStorage.Assets.Effects.BedButterfly:Clone()
    local v35 = math.random(1, #t2 - 1)
    local v36 = v35
    local BillboardGui = clone2:FindFirstChild("BillboardGui")

    if not BillboardGui then
        return nil
    end

    local ImageLabel = BillboardGui:FindFirstChild("ImageLabel")

    if not ImageLabel then
        return nil
    end

    ImageLabel.ImageColor3 = t2[v35 + 1]
    BillboardGui.Size = UDim2.fromScale(5, 5)
    clone2:PivotTo(CFrame.new(p10 + Vector3.new(0, 3, 0)))
    clone2.Parent = clone
    p8.maid:GiveTask(function() -- line: 226
        -- upvalues: clone2 (copy)
        clone2:Destroy()
    end)

    local t9 = {
        moveProgress = 0,
        animationFrameChangeInterval = 0.05,
        part = clone2,
        startPosition = clone2:GetPivot().Position,
        endPosition = clone2:GetPivot().Position,
        moveDuration = MathUtil.randomFloatMaxInclusive(2.5, 3.5),
        spiralRadius = MathUtil.randomFloatMaxInclusive(9, 14),
        spiralSpeed = MathUtil.randomFloatMaxInclusive(0.5, 1),
        spinProgress = MathUtil.randomFloatMaxInclusive(0, 1),
        animationFrameIndex = math.random(0, 3),
        lastAnimationFrameChangeTime = tick()
    }
    local t10 = {}

    table.insert(t10, (AudioManager:playAudioPlayer(GameSound.BUTTERFLY_SWARM_BED_BREAK_FLUTTER, {
        looped = true,
        playbackSpeedMultiplier = 2.4,
        position = p9.Position,
        parent = Workspace
    })))
    table.insert(t10, (AudioManager:playAudioPlayer(GameSound.BUTTERFLY_SWARM_BED_BREAK_FLUTTER, {
        looped = true,
        playbackSpeedMultiplier = 2.6,
        position = p9.Position,
        parent = Workspace
    })))
    table.insert(t10, (AudioManager:playAudioPlayer(GameSound.BUTTERFLY_SWARM_BED_BREAK_FLUTTER, {
        looped = true,
        playbackSpeedMultiplier = 2.8,
        position = p9.Position,
        parent = Workspace
    })))
    p8.maid:GiveTask(function() -- line: 266
        -- upvalues: t10 (copy)
        local v41 = t10

        if t10 ~= nil then
            v41 = #t10
        end

        if not (v41 > 0) then
            return
        end

        local function v42(p13) -- line: 272
            p13:Stop()
            p13:Destroy()
        end

        for v43, v44 in t10 do
            local _ = v43 - 1

            v44:Stop()
            v44:Destroy()
        end

        table.clear(t10)
    end)

    local n3 = 0
    local connection = RunService.Heartbeat:Connect(function(p14) -- line: 284
        -- upvalues: t7 (copy), v36 (ref), t9 (copy), n3 (ref), t1 (copy), t2 (copy)
        local function v45(p15) -- line: 286
            -- upvalues: t1 (copy)
            if not p15 then
                return nil
            end

            local part

            if p15 ~= nil then
                part = p15.part

                if part ~= nil then
                    part = part:FindFirstChild("BillboardGui")
                end
            else
                part = p15
            end

            local v46 = not part

            if not v46 then
                local part = p15.part

                if part ~= nil then
                    part = part.Parent
                end

                v46 = part == nil
            end

            if v46 then
                return nil
            end

            if not (tick() - p15.lastAnimationFrameChangeTime > p15.animationFrameChangeInterval) then
                return
            end

            p15.lastAnimationFrameChangeTime = tick()
            p15.animationFrameIndex = (p15.animationFrameIndex + 1) % 4

            local part2

            if p15 ~= nil then
                part2 = p15.part

                if part2 ~= nil then
                    part2 = part2:FindFirstChild("BillboardGui")

                    if part2 ~= nil then
                        part2 = part2:FindFirstChild("ImageLabel")
                    end
                end
            else
                part2 = p15
            end

            if not part2 then
                return nil
            end

            part2.Position = t1[p15.animationFrameIndex + 1]
        end

        for v47, v48 in t7 do
            v45(v48, v47 - 1, t7)
        end

        local v49 = t9

        if t9 ~= nil then
            v49 = t9.part

            if v49 ~= nil then
                v49 = v49:FindFirstChild("BillboardGui")
            end
        end

        if v49 then
            local part = t9.part

            if part ~= nil then
                part = part.Parent
            end

            v49 = part ~= nil
        end

        if not v49 then
            return
        end

        local BillboardGui = t9.part:FindFirstChild("BillboardGui")
        local v50 = if BillboardGui == nil then BillboardGui else BillboardGui:FindFirstChild("ImageLabel")

        if not BillboardGui or not v50 then
            return nil
        end

        if tick() - t9.lastAnimationFrameChangeTime > t9.animationFrameChangeInterval then
            t9.lastAnimationFrameChangeTime = tick()
            t9.animationFrameIndex = (t9.animationFrameIndex + 1) % 4
            v50.Position = t1[t9.animationFrameIndex + 1]
        end

        n3 += p14 * 0.8
        v50.ImageColor3 = t2[v36 + 1]:Lerp(t2[(v36 + 1) % #t2 + 1], (math.clamp(n3, 0, 1)))

        if n3 >= 1 then
            v36 = (v36 + 1) % #t2
            n3 = 0
        end
    end)

    p8.maid:GiveTask(function() -- line: 380
        -- upvalues: connection (copy)
        if connection.Connected then
            connection:Disconnect()
        end
    end)

    local connection2 = RunService.Heartbeat:Connect(function(p16) -- line: 386
        -- upvalues: t7 (copy), MathExtras (copy)
        local function v55(p17) -- line: 389
            -- upvalues: p16 (copy), MathExtras (copy)
            local part

            if p17 ~= nil then
                part = p17.part

                if part ~= nil then
                    part = part:FindFirstChild("BillboardGui")
                end
            else
                part = p17
            end

            local v56 = not part

            if not v56 then
                local part

                if p17 ~= nil then
                    part = p17.part

                    if part ~= nil then
                        part = part.Parent
                    end
                else
                    part = p17
                end

                v56 = part == nil
            end

            if v56 or p17.moveProgress >= 1 then
                return nil
            end

            p17.moveProgress += p16 / p17.moveDuration
            p17.spinProgress += p16 * p17.spiralSpeed

            local v57 = MathExtras:lerp(p17.startPosition.Y, p17.endPosition.Y, (math.clamp(p17.moveProgress, 0, 1)))
            local v58 = p17.spinProgress * 2 * 3.141592653589793
            local v59 = p17.spiralRadius * (1 - p17.moveProgress)
            local v62 = Vector3.new(p17.endPosition.X + v59 * math.cos(v58), v57, p17.endPosition.Z + v59 * math.sin(v58))

            p17.part:PivotTo(CFrame.new(v62))
        end

        for v63, v64 in t7 do
            v55(v64, v63 - 1, t7)
        end
    end)

    p8.maid:GiveTask(function() -- line: 429
        -- upvalues: connection2 (copy)
        if connection2.Connected then
            connection2:Disconnect()
        end
    end)
    task.wait(3.5)
    task.wait(0.5)
    v5:Destroy()

    for v65, v66 in t7 do
        local _ = v65 - 1

        p8.maid:GiveTask(task.spawn(function() -- line: 442
            -- upvalues: p8 (copy), p10 (copy), v4 (ref), v66 (copy), InQuad (copy), default (copy), MathUtil (copy)
            if not v66 or v66.part.Parent == nil then
                return nil
            end

            local v67 = MathUtil.randomFloatMaxInclusive(-15, 15)
            local v68 = MathUtil.randomFloatMaxInclusive(-15, 15)
            local v70 = p10 + Vector3.new(v67, 30 + MathUtil.randomFloatMaxInclusive(0, 8), v68)
            local v71 = MathUtil.randomFloatMaxInclusive(2, 3)
            local v72

            v72 = default(v71, InQuad, function(p18) -- line: 458
                -- upvalues: v70 (copy), v72 (ref), v66 (copy)
                if v66 == nil or v66.part == nil or v66.part.Parent == nil then
                    v72:Cancel()

                    return nil
                end

                local v73 = v66.endPosition:Lerp(v70, p18)

                v66.part:PivotTo(CFrame.new(v73))
            end, 0, 1)
            v72:Play()
            p8.tweenMaid:GiveTask(function() -- line: 467
                -- upvalues: v72 (ref)
                if v72 then
                    v72:Cancel()
                end
            end)
            task.wait(v71 - 1)

            local v74

            v74 = default(1, InQuad, function(p19) -- line: 475
                -- upvalues: v74 (ref), v4 (ref), v66 (copy)
                local part = v66.part

                if part ~= nil then
                    part = part:FindFirstChild("BillboardGui")
                end

                local v75 = not part

                if not v75 then
                    local part = v66.part

                    if part ~= nil then
                        part = part.Parent
                    end

                    v75 = part == nil
                end

                if v75 then
                    v74:Cancel()

                    return nil
                end

                if v4 then
                    local BillboardGui = v66.part:FindFirstChild("BillboardGui")

                    if BillboardGui then
                        local ImageLabel = BillboardGui:FindFirstChild("ImageLabel")

                        if ImageLabel then
                            ImageLabel.ImageTransparency = p19
                        end
                    end
                end
            end, 0, 1)
            v74:Play():Wait()
            p8.tweenMaid:GiveTask(function() -- line: 502
                -- upvalues: v74 (ref)
                if v74 then
                    v74:Cancel()
                end
            end)
        end))
    end

    p8.maid:GiveTask(task.spawn(function() -- line: 513
        -- upvalues: p8 (copy), p10 (copy), v4 (ref), t9 (copy), InQuad (copy), default (copy)
        local v76 = p10 + Vector3.new(0, 30, 0)
        local v77

        v77 = default(4, InQuad, function(p20) -- line: 521
            -- upvalues: v76 (copy), v77 (ref), t9 (copy)
            if t9 == nil or t9.part == nil or t9.part.Parent == nil then
                v77:Cancel()

                return nil
            end

            local v78 = t9.endPosition:Lerp(v76, p20)

            t9.part:PivotTo(CFrame.new(v78))
        end, 0, 1)
        v77:Play()
        p8.tweenMaid:GiveTask(function() -- line: 530
            -- upvalues: v77 (ref)
            if v77 then
                v77:Cancel()
            end
        end)
        task.wait(3)

        local v79

        v79 = default(1, InQuad, function(p21) -- line: 538
            -- upvalues: v79 (ref), v4 (ref), t9 (copy)
            local part = t9.part

            if part ~= nil then
                part = part:FindFirstChild("BillboardGui")
            end

            local v80 = not part

            if not v80 then
                local part = t9.part

                if part ~= nil then
                    part = part.Parent
                end

                v80 = part == nil
            end

            if v80 then
                v79:Cancel()

                return nil
            end

            if v4 then
                local BillboardGui = t9.part:FindFirstChild("BillboardGui")

                if BillboardGui then
                    local ImageLabel = BillboardGui:FindFirstChild("ImageLabel")

                    if ImageLabel then
                        ImageLabel.ImageTransparency = p21
                    end
                end
            end
        end, 0, 1)
        v79:Play():Wait()
        p8.tweenMaid:GiveTask(function() -- line: 566
            -- upvalues: v79 (ref)
            if v79 then
                v79:Cancel()
            end
        end)
    end))
    p8.maid:GiveTask(task.spawn(function() -- line: 573
        -- upvalues: t10 (copy), Linear (copy), default (copy)
        default(4, Linear, function(p22) -- line: 574
            -- upvalues: t10 (copy)
            for v81, v82 in t10 do
                local _ = v81 - 1

                v82.Volume = 1 - p22
            end
        end, 0, 1):Play()
    end))
    p8.maid:GiveTask(task.spawn(function() -- line: 585
        -- upvalues: p8 (copy)
        task.wait(10)
        p8.tweenMaid:DoCleaning()
        p8.maid:DoCleaning()
    end))
end

KnitClient.CreateController(self.new())

return nil
