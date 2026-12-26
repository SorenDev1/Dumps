-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local OutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local v1 = Random.new()
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "RibbonKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 32
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.calculateSourcePositionForTime(_, p4, p5, p6, p7, p8) -- line: 36
    -- upvalues: OutQuad (copy)
    return p4.Position + Vector3.new(math.sin(p5 + p6) * 8, OutQuad(math.clamp(p7, 0, 6), 0, 9, 6) + math.noise(p5 + p8) * 2, math.cos(p5 + p6) * 8)
end

function self.onKill(p9, _, p11, p12) -- line: 41
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy), WeldUtil (copy), KillEffect (copy), v1 (copy)
    local v9 = Maid.new()

    p11.Archivable = true

    local clone = p11:Clone()

    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p12)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p9, p11)
    v9:GiveTask(clone)

    local STRING_KILL_EFFECT = GameSound.STRING_KILL_EFFECT
    local t4 = {
        rollOffMaxDistance = 150,
        rollOffMinDistance = 50,
        position = p12.Position
    }
    local t5 = {}

    v9:GiveTask(AudioManager:playAudio(STRING_KILL_EFFECT, t4))

    local v10 = p12 * CFrame.new(0, -3.5, 0)
    local v11 = make("Part", {
        Anchored = true,
        CanCollide = false,
        Size = Vector3.new(1, 1, 1),
        Transparency = 1,
        Parent = Workspace,
        CFrame = v10,
        CustomPhysicalProperties = PhysicalProperties.new(10, 1, 1)
    })

    GameQueryUtil:setQueryIgnored(v11, true)
    v9:GiveTask(v11)

    local v12 = make("Part", {
        Anchored = true,
        CanCollide = false,
        Size = Vector3.new(1, 1, 1),
        Transparency = 1,
        Parent = Workspace,
        CFrame = v10 * CFrame.new(0, 8, 0)
    })

    GameQueryUtil:setQueryIgnored(v11, true)
    v9:GiveTask(v12)

    local v13 = make("Attachment", {
        Parent = v12
    })

    v9:GiveTask(v13)

    local v14 = make("Part", {
        Anchored = true,
        Transparency = 1,
        CanCollide = false,
        Size = Vector3.new(1, 1, 1),
        Parent = Workspace,
        CFrame = p12 * CFrame.new(-5, 0, 0)
    })

    GameQueryUtil:setQueryIgnored(v14, true)
    v9:GiveTask(v14)

    local v15 = make("Attachment", {
        Parent = v14
    })
    local t8 = {
        Visible = false,
        Thickness = 0.2,
        Color = BrickColor.new("Bright red"),
        Parent = v13
    }

    t8.Length = (v11.Position - v14.Position).Magnitude
    t8.Attachment0 = v13
    t8.Attachment1 = v15

    local v16 = make("RopeConstraint", t8)
    local v17 = make("Folder", {
        Parent = Workspace
    })

    v9:GiveTask(v17)

    local clone2 = ReplicatedStorage.Assets.Effects.RopeSegment:Clone()

    GameQueryUtil:setQueryIgnored(clone2, true)
    clone2.Color = Color3.fromRGB(255, 0, 0)
    clone2.Parent = Workspace
    v9:GiveTask(clone2)

    local t9 = {
        position = v14.Position
    }

    t9.relativePosition = clone.HumanoidRootPart.Position - v14.Position

    local t10 = {
        t9
    }
    local v18 = math.random() * 500
    local v19 = math.random() * 500
    local n1 = 0

    t5[1] = 0

    local v20 = false

    v9:GiveTask(RunService.Heartbeat:Connect(function(p13) -- line: 140
        -- upvalues: p9 (copy), v9 (copy), clone (copy), v10 (copy), v11 (copy), v13 (copy), v14 (copy), v16 (copy), v17 (copy), clone2 (copy), t10 (copy), v18 (copy), v19 (copy), n1 (ref), t5 (copy), v20 (ref), GameQueryUtil (copy), ReplicatedStorage (copy), Workspace (copy), WeldUtil (copy), v1 (copy)
        if not (n1 > 2.8) then
            local Magnitude = (p9:calculateSourcePositionForTime(v10, t5[1] + p13 * 50, v18, n1 + p13, v19) - v11.Position).Magnitude
            local v26 = math.clamp(if n1 < 0.1 then 1 else math.floor(Magnitude / 0.5), 0, 20)
            local v27 = false
            local n2 = 0

            while true do
                if v27 then
                    n2 += 1
                else
                    v27 = true
                end

                if not (n2 < v26) then
                    break
                end

                local v28 = p13 * ((n2 + 1) / v26)
                local v29 = n1 + v28
                local v30 = p9:calculateSourcePositionForTime(v10, t5[1] + v28 * 50, v18, v29, v19)

                v11.Position = v30

                local v31 = t10[#t10 - 1 + 1]
                local v32 = v31.position - v30
                local v33 = RaycastParams.new()

                v33.FilterType = Enum.RaycastFilterType.Whitelist
                v33.FilterDescendantsInstances = { clone, v17 }

                local v34 = Workspace:Raycast(v30, v32, v33)

                if v34 and (v31 == nil or (v31.position - v34.Position).Magnitude > 0.2) then
                    local v35 = v34.Position + v34.Normal * 0.05
                    local t11 = {
                        position = v35
                    }

                    t11.relativePosition = v35 - clone.HumanoidRootPart.Position
                    table.insert(t10, t11)

                    if v31 and #t10 > 2 then
                        local clone2 = ReplicatedStorage.Assets.Effects.RopeSegment:Clone()

                        GameQueryUtil:setQueryIgnored(clone2, true)
                        clone2.Color = Color3.fromRGB(255, 0, 0)
                        clone2.Anchored = false

                        local v36 = v31.position:Lerp(v35, 0.5)

                        clone2.Size = Vector3.new(0.1, 0.1, (v31.position - v35).Magnitude)
                        clone2:PivotTo(CFrame.lookAt(v36, v35))
                        clone2.Parent = v17
                        WeldUtil:weldPartsWithJoint(clone.HumanoidRootPart, clone2, "Weld")
                        v9:GiveTask(clone2)
                    end
                end
            end
        elseif v20 == false then
            v20 = true
            v16.Length = 10
            v14:Destroy()
            clone.HumanoidRootPart.Anchored = false
            clone.Humanoid:ChangeState(Enum.HumanoidStateType.Physics)

            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.CanCollide = false
                end
            end

            task.delay(0.05, function() -- line: 153
                -- upvalues: clone (copy), v1 (copy)
                clone.HumanoidRootPart:ApplyImpulse(Vector3.new(clone.HumanoidRootPart.AssemblyMass * 60, clone.HumanoidRootPart.AssemblyMass * 60, clone.HumanoidRootPart.AssemblyMass * 60) * (Vector3.new(0, 1, 0) + v1:NextUnitVector() * 0.1))
            end)
            task.delay(0.37, function() -- line: 160
                -- upvalues: v9 (copy)
                v9:DoCleaning()
            end)
        end

        t5[1] += p13 * 50
        n1 += p13

        local v37 = t10[#t10 - 1 + 1]
        local v38 = if n1 > 2.8 then v13.WorldPosition else v11.Position

        if not v37 then
            return
        end

        local v39 = clone.HumanoidRootPart.Position + v37.relativePosition
        local v40 = v39:Lerp(v38, 0.5)

        clone2.Size = Vector3.new(0.1, 0.1, (v39 - v38).Magnitude)
        clone2:PivotTo(CFrame.lookAt(v40, v38))
    end))

    return v9
end

return self
