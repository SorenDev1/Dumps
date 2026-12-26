-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local SingleMotor = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src").SingleMotor
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "TranquilityEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TranquilityEmoteController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: KnitClient (copy), v1 (copy), SingleMotor (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), KnitController (copy), EmoteType (copy), GameSound (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local ZEN_HOVER = EmoteType.ZEN_HOVER
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 42
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 48
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 52
        -- upvalues: Maid (copy), EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
        p3.maid = Maid.new()
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 56
        -- upvalues: v1 (copy), SingleMotor (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy)
        local clone = ReplicatedStorage.Assets.Effects.ButterflyConsumeEffect.ParticleAttachment:Clone()

        clone.Parent = Workspace.Terrain
        p4.maid:GiveTask(clone)

        local t7 = {}

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                t7[descendant] = v1.copy(descendant.Size.Keypoints)
            end
        end

        p4:playAudio(GameSound.SPIRIT_EFFECT, p5, {
            rollOffMaxDistance = 100,
            position = p6:GetPivot().Position
        })

        local t8 = {}
        local v6 = Random.new()
        local n1 = 0
        local v7 = false

        while true do
            if v7 then
                n1 += 1
            else
                v7 = true
            end

            if n1 < 10 then
                local v11 = p6:GetPivot() * CFrame.new(math.sin(v6:NextNumber(0, 1) * 100) * 5, 0, math.cos(v6:NextNumber(0, 1) * 100) * 5)
                local clone = ReplicatedStorage.Assets.Effects.KillEffectButterfly:Clone()

                clone:PivotTo(CFrame.lookAt(v11.Position, p6:GetPivot().Position))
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

                v15:onStep(function(p9) -- line: 115
                    -- upvalues: clone (copy)
                    if clone.PrimaryPart then
                        clone.PrimaryPart.Size = Vector3.new(p9, p9, p9)
                    end
                end)
                table.insert(t8, {
                    partCount = 1,
                    consuming = false,
                    instance = clone,
                    origin = v11,
                    seed = v6:NextNumber(-50000, 50000),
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

        p8:GiveTask(RunService.Heartbeat:Connect(function(p10) -- line: 135
            -- upvalues: p6 (copy), t8 (copy)
            for _, v16 in t8 do
                v16.elapsedTime += p10

                local Pivot = v16.instance:GetPivot()
                local v20 = Vector3.new(math.noise(v16.elapsedTime / 3, v16.seed, 0) * 0.5, math.noise(v16.elapsedTime / 3, 1, -v16.seed) * 0.5, math.noise(v16.elapsedTime / 3, 0, v16.seed * 2) * 0.5)
                local v27 = (p6:GetPivot().Position + Vector3.new(math.sin(v16.elapsedTime * 0.5) * 6, math.sin(v16.elapsedTime + v16.seed) * 3, math.cos(v16.elapsedTime * 0.5) * 6) - Pivot.Position).Unit * -0.3
                local Position2 = p6:GetPivot().Position
                local PivotPosition = Pivot.Position
                local v28 = v20 + (if (Position2 - Vector3.new(0, 1, 0) - PivotPosition).Y > 0 then Vector3.new(0, -0.6, 0) else Vector3.new()) + v27
                local v29 = (Pivot * CFrame.new(0, 0, 3)).Position + v28 - Pivot.Position
                local _CFrame = CFrame
                local PivotPosition2, PivotPosition3 = Pivot.Position, Pivot.Position

                v16.goalAttachment.WorldCFrame = _CFrame.lookAt(PivotPosition2, PivotPosition3 + v28)
                v16.linearVelocity.VectorVelocity = v29.Unit * 4
            end
        end))
        p8:GiveTask(function() -- line: 165
            -- upvalues: t8 (copy)
            for _, v30 in t8 do
                v30.instance:Destroy()
                v30.goalAttachment:Destroy()
                v30.motor:destroy()
            end
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 173
    end

    EmoteHandlerController:registerHandler(ZEN_HOVER, self)
end

KnitClient.CreateController(self.new())

return nil
