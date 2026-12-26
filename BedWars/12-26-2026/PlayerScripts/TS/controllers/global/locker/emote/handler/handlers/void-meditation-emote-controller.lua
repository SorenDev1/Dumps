-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local SingleMotor = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src").SingleMotor
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util")
local findSurfacePosition, getClosestBlockReferenceBelowWorldPosition = v2.findSurfacePosition, v2.getClosestBlockReferenceBelowWorldPosition
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "VoidMeditationEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidMeditationEmoteController"
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: default (copy), BlockEngine (copy), KnitClient (copy), v1 (copy), Linear (copy), SingleMotor (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), findSurfacePosition (copy), getClosestBlockReferenceBelowWorldPosition (copy), EmoteType (copy), GameSound (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local VOID_MEDITATION = EmoteType.VOID_MEDITATION
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 51
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 57
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 61
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 64
        -- upvalues: default (copy), BlockEngine (copy), v1 (copy), Linear (copy), SingleMotor (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), findSurfacePosition (copy), getClosestBlockReferenceBelowWorldPosition (copy), GameSound (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p5)
        local t7 = {
            Name = "EmotePart",
            Transparency = 1,
            Size = Vector3.new(1, 1, 1),
            Parent = Workspace
        }

        t7.Position = p6.Head.Position + Vector3.new(0, 6, 0)
        t7.Anchored = true
        t7.CanCollide = false

        local v7 = make("Part", t7)
        local v8 = make("PointLight", {
            Name = "EmotePointLight",
            Brightness = 0,
            Range = 10,
            Enabled = true,
            Parent = v7,
            Color = Color3.fromRGB(133, 46, 158)
        })
        local v9 = default2(1, Linear, function(p9) -- line: 88
            -- upvalues: v8 (copy)
            v8.Brightness = p9
        end, 0, 2)
        local v10 = getClosestBlockReferenceBelowWorldPosition(p6:GetPivot().Position, 3)

        if v10 ~= nil then
            v10 = v10.blockPosition
        end

        if v10 == nil then
            v10 = BlockEngine:getBlockPosition(p6:GetPivot().Position)
        end

        local v11 = findSurfacePosition(v10)
        local clone = ReplicatedStorage.Assets.Effects.VoidMeditationPortal:Clone()

        if v11 == nil then
            v11 = p6:GetPivot().Position - Vector3.new(0, 2, 0)
        end

        clone:PivotTo(CFrame.new(v11))
        clone.Parent = Workspace
        p8:GiveTask(function() -- line: 111
            -- upvalues: clone (copy)
            clone:Destroy()
        end)

        local v12 = p6:WaitForChild("Humanoid", 5)

        if v12 then
            local v13 = v12:WaitForChild("Animator", 5)

            if v13 then
                local track = v13:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.VOID_MEDITATION_KNEEL))
                local track2 = v13:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.VOID_MEDITATION_IDLE))

                track:Play()
                v9:Play()

                local v14 = p4:playAudio(GameSound.VOID_PORTAL_LOOP, p5, {
                    looped = true,
                    volumeMultiplier = 0.4,
                    position = p6:GetPivot().Position
                })

                p8:GiveTask(function() -- line: 140
                    -- upvalues: v7 (copy), v8 (copy), v9 (copy), track (copy), v14 (copy)
                    v7:Destroy()
                    v8:Destroy()
                    v9:Cancel()
                    track:Stop()
                    track:Destroy()
                    v14:Destroy()
                end)
                track:GetMarkerReachedSignal("freeze"):Connect(function() -- line: 148
                    -- upvalues: p8 (copy), track (copy), track2 (copy)
                    track:AdjustSpeed(0)
                    track2:Play()
                    track:Stop(1)
                    p8:GiveTask(function() -- line: 152
                        -- upvalues: track2 (copy)
                        track2:Stop()
                        track2:Destroy()
                    end)
                end)

                local clone = ReplicatedStorage.Assets.Effects.ButterflyConsumeEffect.ParticleAttachment:Clone()

                clone.Parent = Workspace.Terrain
                p8:GiveTask(clone)

                local t8 = {}

                for _, descendant in clone:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        t8[descendant] = v1.copy(descendant.Size.Keypoints)
                    end
                end

                local t9 = {}
                local v15 = Random.new()
                local n1 = 0
                local v16 = false

                while true do
                    if v16 then
                        n1 += 1
                    else
                        v16 = true
                    end

                    if n1 < 10 then
                        local v20 = p6:GetPivot() * CFrame.new(math.sin(v15:NextNumber(0, 1) * 100) * 5, 0, math.cos(v15:NextNumber(0, 1) * 100) * 5)
                        local clone = ReplicatedStorage.Assets.Effects.KillEffectVoidShadow:Clone()

                        clone:PivotTo(CFrame.lookAt(v20.Position, p6:GetPivot().Position))
                        clone.Parent = Workspace

                        local v21 = make("Attachment", {
                            Parent = clone.PrimaryPart
                        })
                        local v22 = make("Attachment", {
                            Parent = Workspace.Terrain
                        })
                        local v23 = make("LinearVelocity", {
                            Parent = clone.PrimaryPart,
                            MaxForce = clone.PrimaryPart.AssemblyMass * 10,
                            Attachment0 = v21
                        })

                        make("AlignOrientation", {
                            MaxTorque = 5E+07,
                            Responsiveness = 3,
                            Parent = clone.PrimaryPart,
                            Attachment0 = v21,
                            Attachment1 = v22
                        })
                        clone.PrimaryPart.Anchored = false

                        local v24 = SingleMotor.new(1)

                        v24:onStep(function(p10) -- line: 209
                            -- upvalues: clone (copy)
                            if clone.PrimaryPart then
                                clone.PrimaryPart.Size = Vector3.new(p10, p10, p10)
                            end
                        end)
                        table.insert(t9, {
                            partCount = 1,
                            instance = clone,
                            origin = v20,
                            seed = v15:NextNumber(-50000, 50000),
                            linearVelocity = v23,
                            goalAttachment = v22,
                            elapsedTime = n1 * 0.6283185307179586 * 2,
                            motor = v24
                        })
                        continue
                    end

                    break
                end

                p8:GiveTask(RunService.Heartbeat:Connect(function(p11) -- line: 227
                    -- upvalues: p6 (copy), t9 (copy)
                    for _, v25 in t9 do
                        v25.elapsedTime += p11

                        local Pivot = v25.instance:GetPivot()
                        local v29 = Vector3.new(math.noise(v25.elapsedTime / 3, v25.seed, 0) * 0.5, math.noise(v25.elapsedTime / 3, 1, -v25.seed) * 0.5, math.noise(v25.elapsedTime / 3, 0, v25.seed * 2) * 0.5)
                        local v36 = (p6:GetPivot().Position + Vector3.new(math.sin(v25.elapsedTime * 0.5) * 6, math.sin(v25.elapsedTime + v25.seed) * 3, math.cos(v25.elapsedTime * 0.5) * 6) - Pivot.Position).Unit * -0.3
                        local Position2 = p6:GetPivot().Position
                        local PivotPosition = Pivot.Position
                        local v37 = v29 + (if (Position2 - Vector3.new(0, 1, 0) - PivotPosition).Y > 0 then Vector3.new(0, -0.6, 0) else Vector3.new()) + v36
                        local v38 = (Pivot * CFrame.new(0, 0, 3)).Position + v37 - Pivot.Position
                        local _CFrame = CFrame
                        local PivotPosition2, PivotPosition3 = Pivot.Position, Pivot.Position

                        v25.goalAttachment.WorldCFrame = _CFrame.lookAt(PivotPosition2, PivotPosition3 + v37)
                        v25.linearVelocity.VectorVelocity = v38.Unit * 4
                    end
                end))
                p8:GiveTask(function() -- line: 257
                    -- upvalues: t9 (copy)
                    for _, v39 in t9 do
                        v39.instance:Destroy()
                        v39.goalAttachment:Destroy()
                        v39.motor:destroy()
                    end
                end)

                return
            end

            if not PlayerByUserId or PlayerByUserId.Character ~= p6 or not p6:IsDescendantOf(Workspace) then
                return nil
            end

            default.Warn("[VoidMeditationEmoteController] Missing Animator for user " .. tostring(p5))
        else
            if not PlayerByUserId or PlayerByUserId.Character ~= p6 or not p6:IsDescendantOf(Workspace) then
                return nil
            end

            default.Warn("[VoidMeditationEmoteController] Missing Humanoid for user " .. tostring(p5))
        end

        return nil
    end

    function self.onDisable(_, _, _, _) -- line: 265
    end

    EmoteHandlerController:registerHandler(VOID_MEDITATION, self)
end

KnitClient.CreateController(self.new())

return nil
