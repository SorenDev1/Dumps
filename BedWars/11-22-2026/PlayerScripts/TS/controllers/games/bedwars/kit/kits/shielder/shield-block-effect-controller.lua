-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConstantManager, GameQueryUtil, AudioManager = out.ConstantManager, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, Players, TweenService, Workspace = services.Debris, services.Players, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = ConstantManager.registerConstants(script, {
    velX = 5,
    velY = 12,
    velZ = 5,
    gravity = 0.8
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "ShieldBlockEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ShieldBlockEffectController"
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), KnitController (copy), AnimationType (copy), ItemType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = { AnimationType.KNIGHT_SHIELD_RAISE_SHIELD }
    })
    default.Client:OnEvent("ShieldBlocked", function(p3) -- line: 47
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), Workspace (copy), ItemType (copy), GameSound (copy)
        local v4 = p3.entity:FindFirstChild(ItemType.INFERNAL_SHIELD)

        if not (v4 and (v4.Handle.BlockEffectAttachment.WorldCFrame.Position - Workspace.CurrentCamera.CFrame.Position).Magnitude <= 150) then
            return
        end

        p2:spawnShieldBlockParticles(v4.Handle.BlockEffectAttachment.WorldCFrame.Position, {
            amount = 5
        })
        AudioManager:playAudio(GameSound.SHIELD_BLOCKED, {
            position = if p3.entity == Players.LocalPlayer.Character then nil else p3.entity:GetPrimaryPartCFrame().Position
        })
    end)
end

function self.spawnShieldBlockParticles(_, p5, p6) -- line: 64
    -- upvalues: RuntimeLib (copy), GameQueryUtil (copy), Debris (copy), TweenService (copy), Workspace (copy), v1 (copy)
    local n1 = 0
    local v5 = false

    while true do
        if v5 then
            n1 += 1
        else
            v5 = true
        end

        local v6 = if p6 == nil then p6 else p6.amount

        if v6 == nil then
            v6 = 1
        end

        if n1 < v6 then
            local v10 = Vector3.new(math.random(-100, 100) / 100 * v1.velX, math.random(50, 100) / 100 * v1.velY, math.random(-100, 100) / 100 * v1.velZ) * 0.75
            local v11 = 0.18 * math.random(80, 150) / 100
            local v12 = Color3.fromRGB(195, 43, 43)
            local Part = Instance.new("Part")

            Part.Size = Vector3.new(v11, v11, v11)
            Part.CFrame = CFrame.new(p5)
            Part.AssemblyLinearVelocity = v10
            Part.Transparency = 0
            Part.Material = Enum.Material.Neon
            Part.Color = v12
            Part.CanCollide = false
            RuntimeLib.Promise.defer(function() -- line: 101
                -- upvalues: Part (copy)
                task.wait(0.05)
                Part.CanCollide = true
            end)
            Part.CollisionGroup = "BlockParticles"
            GameQueryUtil:setQueryIgnored(Part)

            local BodyForce = Instance.new("BodyForce")

            BodyForce.Force = Vector3.new(0, Part:GetMass() * Workspace.Gravity * v1.gravity, 0)
            BodyForce.Parent = Part

            local BoolValue = Instance.new("BoolValue")

            BoolValue.Name = "Targettable"
            BoolValue.Value = false
            BoolValue.Parent = Part
            Part.Parent = Workspace
            RuntimeLib.Promise.delay(0.3 + math.random() * 0.15):andThen(function() -- line: 117
                -- upvalues: Part (copy), TweenService (copy)
                TweenService:Create(Part, TweenInfo.new(0.18), {
                    Size = Vector3.new(0, 0, 0),
                    Transparency = 1
                }):Play()
            end)
            Debris:AddItem(Part, 1.3)
            continue
        end

        break
    end
end

KnitClient.CreateController(self.new())

return nil
