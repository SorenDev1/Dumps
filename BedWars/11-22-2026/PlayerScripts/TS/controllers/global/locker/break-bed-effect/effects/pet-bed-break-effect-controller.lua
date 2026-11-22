-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, MathExtras, RandomUtil, AudioManager = out.AudioCategory, out.MathExtras, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutQuad, InQuad = v1.InOutQuad, v1.InQuad
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "PetBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.PET)
    p1.Name = "PetBreakEffectController"
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, p4, p5, p6, _) -- line: 45
    task.spawn(function() -- line: 46
        -- upvalues: p3 (copy), p4 (copy), p5 (copy), p6 (copy)
        p3:createEffect(p5, p4, p6)
    end)
end

function self.createEffect(p8, p9, p10, p11) -- line: 50
    -- upvalues: default (copy), AudioCategory (copy), MathExtras (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), InOutQuad (copy), InQuad (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), PlaceUtil (copy)
    local v4 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p11)

    if v4 then
        p8.maid:GiveTask(v4)
        v4.Name = "BedBreakEffectBedClone"
        v4:PivotTo(p9)
        v4.Parent = Workspace

        local Descendants = v4:GetDescendants()

        local function v5(p12) -- line: 62
            if not (p12:IsA("BasePart") or p12:IsA("MeshPart")) then
                return
            end

            p12.CanCollide = false
            p12.CanQuery = false
            p12.CanTouch = false
        end

        for v6, v7 in Descendants do
            local _ = v6 - 1

            if v7:IsA("BasePart") or v7:IsA("MeshPart") then
                v7.CanCollide = false
                v7.CanQuery = false
                v7.CanTouch = false
            end
        end

        local clone = ReplicatedStorage.Assets.Misc.PetBedWings:Clone()
        local v8 = clone:GetScale() / v4:GetScale()
        local Scale = clone:GetScale()
        local Pivot = v4:GetPivot()
        local v9 = CFrame.new((Vector3.new(0, 1.303, 1.384)))
        local v10 = CFrame.Angles(0, 0, 0)

        clone:PivotTo(Pivot * v9 * v10)
        clone.Parent = Workspace
        p8.maid:GiveTask(clone)
        p8.maid:GiveTask(task.spawn(function() -- line: 85
            -- upvalues: p8 (copy), clone (copy), default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
            local v11 = clone:WaitForChild("AnimationController", 3)

            if not (if v11 == nil then v11 else v11:IsA("AnimationController")) then
                default.Warn("[PetBreakEffectController] Missing AnimationController on " .. clone:GetFullName())

                return nil
            end

            local v12 = v11:WaitForChild("Animator", 3)

            if if v12 == nil then v12 else v12:IsA("Animator") then
                local v13 = GameAnimationUtil:playAnimation(v12, AnimationType.FLYING_LUCKY_BLOCK_FLAP)

                if v13 ~= nil then
                    v13:AdjustSpeed(2)
                end

                if v13 ~= nil then
                    v13 = v13.DidLoop:Connect(function() -- line: 111
                        -- upvalues: p8 (copy), clone (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
                        local v14 = AudioManager:playAudio(RandomUtil.fromList(GameSound.FLYING_LUCKY_BLOCK_WING_FLAP_1, GameSound.FLYING_LUCKY_BLOCK_WING_FLAP_2), {
                            volumeMultiplier = 0.05,
                            position = clone:GetPivot().Position,
                            playbackSpeedMultiplier = math.random(7, 10),
                            category = AudioCategory.COSMETICS
                        })

                        p8.maid:GiveTask(v14)
                    end)
                end

                p8.maid:GiveTask(function() -- line: 122
                    -- upvalues: v13 (ref)
                    local v15 = v13

                    if v13 ~= nil then
                        v15 = v13:Disconnect()
                    end

                    return v15
                end)

                return
            end

            default.Warn("[PetBreakEffectController] Missing Animator on " .. clone:GetFullName())

            return nil
        end))

        local connection = RunService.Heartbeat:Connect(function() -- line: 131
            -- upvalues: v4 (copy), clone (copy), v8 (copy), Scale (copy)
            clone:ScaleTo(v4:GetScale() * v8)

            local Pivot = v4:GetPivot()
            local v16 = clone:GetScale() / Scale
            local v17 = CFrame.new(Vector3.new(0, 1.303, 1.384) * v16)
            local v18 = CFrame.Angles(0, 0, 0)

            clone:PivotTo(Pivot * v17 * v18)
        end)

        p8.maid:GiveTask(connection)

        local Scale2 = v4:GetScale()

        default2(2, InOutQuad, function(p13) -- line: 144
            -- upvalues: v4 (copy), Scale2 (copy), MathExtras (copy)
            v4:ScaleTo(MathExtras:lerp(Scale2, 0.2, p13))
        end, 0, 1):Play()

        local LockerPreview

        if PlaceUtil.isLobbyServer() then
            LockerPreview = Workspace:FindFirstChild("LockerPreview")

            if LockerPreview ~= nil then
                LockerPreview = LockerPreview:FindFirstChild("CameraSubject")
            end
        else
            LockerPreview = p10.Character

            if LockerPreview ~= nil then
                LockerPreview = LockerPreview.PrimaryPart
            end
        end

        if LockerPreview then
            local Position, Rotation = v4:GetPivot().Position, v4:GetPivot().Rotation
            local LockerPreview2 = LockerPreview

            default2(2, InQuad, function(p14) -- line: 175
                -- upvalues: v4 (copy), Position (copy), Rotation (copy), LockerPreview2 (copy)
                local v20 = Position:Lerp(LockerPreview2.Position + Vector3.new(5, 2, 0), p14)
                local v21 = LockerPreview2.Position + Vector3.new(0, 2, 0)
                local v22 = Rotation:Lerp(CFrame.lookAt(v20, v21).Rotation, p14)

                v4:PivotTo(CFrame.new(v20) * v22)
            end, 0, 1):Play():Wait()

            local n1 = 0
            local connection2 = RunService.Heartbeat:Connect(function(p15) -- line: 191
                -- upvalues: v4 (copy), LockerPreview2 (copy), n1 (ref)
                local v23 = LockerPreview2.Position + Vector3.new(0, 2, 0)

                n1 += 100 * p15

                local v26 = math.rad(n1)
                local v27 = LockerPreview2.Position + Vector3.new(0, 2, 0)
                local v28 = v23.X + math.cos(v26) * 5
                local v29 = v23.Z + math.sin(v26) * 5
                local v31 = v23.Y + math.sin(n1 * 0.05) * 0.5

                v4:PivotTo(CFrame.new(Vector3.new(v28, v31, v29), v27))
            end)

            p8.maid:GiveTask(connection2)
            p8.maid:GiveTask(task.delay(20, function() -- line: 207
                -- upvalues: v4 (copy), clone (copy), connection (copy), connection2 (copy)
                connection2:Disconnect()
                v4:Destroy()
                connection:Disconnect()
                clone:Destroy()
            end))

            return
        end

        task.delay(2, function() -- line: 165
            -- upvalues: v4 (copy)
            return v4:Destroy()
        end)
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
