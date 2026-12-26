-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, OutQuad = v1.InQuad, v1.OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local v2 = Random.new()
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "SnowballKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 39
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 43
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), InQuad (copy), OutQuad (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), GameSound (copy), GameWorldUtil (copy), WeldUtil (copy), KillEffect (copy), v2 (copy)
    local v5 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone:PivotTo(p6)
    clone.Parent = Workspace
    clone.HumanoidRootPart.Anchored = false
    clone.Humanoid:ChangeState(Enum.HumanoidStateType.Physics)
    KillEffect.hideCharacter(p3, p5)
    v5:GiveTask(clone)

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(descendant, false)
        end
    end

    AudioManager:playAudio(GameSound.SNOWBALL_KILL_EFFECT, {
        rollOffMaxDistance = 150,
        rollOffMinDistance = 50,
        position = clone.HumanoidRootPart.Position,
        parent = clone.HumanoidRootPart
    })

    local clone2 = ReplicatedStorage.Assets.Effects.SnowballHit.Attachment:Clone()

    clone2.Parent = Workspace.Terrain
    v5:GiveTask(clone2)

    local n1 = 0
    local n2 = 0

    v5:GiveTask(RunService.Heartbeat:Connect(function(p7) -- line: 70
        -- upvalues: p6 (copy), v5 (copy), clone (copy), clone2 (copy), n1 (ref), n2 (ref), GameQueryUtil (copy), InQuad (copy), OutQuad (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameWorldUtil (copy), WeldUtil (copy), v2 (copy)
        n1 += p7

        if not (n1 - n2 > 0.1) then
            return
        end

        n2 = n1

        local v6 = p6.Position + GameWorldUtil.randomUnitVector(Vector3.new(0, 1, 0), 1.5707963267948966) * 14
        local v7 = make("Part", {
            Size = Vector3.new(1, 1, 1),
            Transparency = 1,
            Anchored = false,
            CanCollide = true,
            Shape = Enum.PartType.Ball,
            Color = Color3.fromRGB(199, 232, 255),
            CFrame = CFrame.new(v6),
            CustomPhysicalProperties = PhysicalProperties.new(10, 1, 0, 1, 0),
            TopSurface = Enum.SurfaceType.Smooth,
            BottomSurface = Enum.SurfaceType.Smooth,
            Parent = Workspace
        })

        v7.CollisionGroup = "snowball"
        GameQueryUtil:setQueryIgnored(v7, true)
        v5:GiveTask(v7)
        default(0.1, InQuad, function(p8) -- line: 94
            -- upvalues: v7 (copy)
            v7.Transparency = p8

            return v7.Transparency
        end, 1, 0)
        v7.CollisionGroup = "DisablePlayerCollisions"

        local Unit = (clone:GetPivot().Position - v6).Unit

        v7:ApplyImpulse(Unit * (v7.AssemblyMass * (50 + v2:NextNumber(0, 50))))

        local connection

        connection = v7.Touched:Connect(function(p9) -- line: 104
            -- upvalues: v7 (copy), Unit (copy), connection (ref), v5 (copy), clone (copy), clone2 (copy), GameQueryUtil (copy), OutQuad (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), WeldUtil (copy)
            if GameQueryUtil:isQueryIgnored(p9) then
                return nil
            end

            connection:Disconnect()

            local v8 = GameQueryUtil:raycast(v7.Position - Unit * 5, Unit * 10)

            if v8 then
                local clone3 = ReplicatedStorage.Assets.Effects.OilPart:Clone()

                clone3.Color = Color3.fromRGB(199, 232, 255)
                clone3.Parent = Workspace

                local _CFrame = CFrame
                local Position, Position2, Normal = v8.Position, v8.Position, v8.Normal

                clone3.CFrame = _CFrame.lookAt(Position, Position2 + Normal)
                GameQueryUtil:setQueryIgnored(clone3, true)
                clone3.CanCollide = false
                clone3.CanQuery = false
                clone3.Anchored = true

                if v8.Instance:IsDescendantOf(clone) then
                    clone3.Anchored = false
                    WeldUtil:weldParts(clone.HumanoidRootPart, clone3)
                end

                clone2.WorldCFrame = clone3.CFrame

                for _, descendant in clone2:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit((descendant:GetAttribute("EmitCount")))
                    end
                end

                default(0.5, OutQuad, function(p10) -- line: 137
                    -- upvalues: clone3 (copy)
                    clone3.Size = (Vector3.new(0.3, 0.3, 0.1)):Lerp(Vector3.new(1, 1, 0.1), p10)
                    clone3.Color = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(199, 232, 255), p10)
                end, 0, 1)
                v5:GiveTask(clone3)
            end

            v7.LocalTransparencyModifier = 1
            task.delay(0.1, function() -- line: 144
                -- upvalues: v7 (copy)
                v7:Destroy()
            end)
        end)
    end))
    task.delay(6, function() -- line: 150
        -- upvalues: v5 (copy)
        v5:DoCleaning()
    end)

    return v5
end

return self
