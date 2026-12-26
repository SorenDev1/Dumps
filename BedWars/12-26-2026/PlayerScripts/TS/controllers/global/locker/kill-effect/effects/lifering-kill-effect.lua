-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InExpo, Linear, OutExpo = v1.InExpo, v1.Linear, v1.OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local v2 = Random.new()
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "LiferingKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 30
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 34
    -- upvalues: InExpo (copy), Linear (copy), OutExpo (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), WeldUtil (copy), KillEffect (copy), v2 (copy)
    local v5 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v5:GiveTask(clone)

    local t4 = {
        WorldPosition = p6.Position + Vector3.new(0, 100, 0)
    }

    t4.Parent = Workspace.Terrain

    local v6 = make("Attachment", t4)

    v5:GiveTask(v6)

    local clone2 = ReplicatedStorage.Assets.Misc.LifeRing:Clone()

    clone2.Parent = Workspace
    clone2:PivotTo(p6 * CFrame.new(0, 100, 0))

    local PrimaryPart = clone2.PrimaryPart
    local v9 = make("Attachment", {
        Position = Vector3.new(v2:NextNumber(-1, 1) * 1.5, 0, v2:NextNumber(-1, 1) * 1.5),
        Parent = PrimaryPart
    })
    local v12 = make("Attachment", {
        Position = Vector3.new(v2:NextNumber(-1, 1) * 1.5, 0, v2:NextNumber(-1, 1) * 1.5),
        Parent = PrimaryPart
    })

    v5:GiveTask(clone2)

    local v14 = make("BodyForce", {
        Force = Vector3.new(0, PrimaryPart.AssemblyMass * 50, 0),
        Parent = PrimaryPart
    })
    local v15 = make("SpringConstraint", {
        Visible = true,
        Stiffness = 500,
        Damping = 20,
        FreeLength = 10,
        Attachment0 = v6,
        Attachment1 = v9,
        Parent = PrimaryPart
    })
    local v16 = make("SpringConstraint", {
        Visible = true,
        Stiffness = 500,
        Damping = 20,
        FreeLength = 10,
        Attachment0 = v6,
        Attachment1 = v12,
        Parent = PrimaryPart
    })

    v5:GiveTask(v15)
    v5:GiveTask(v16)
    task.spawn(function() -- line: 91
        -- upvalues: p6 (copy), clone (copy), v6 (copy), clone2 (copy), PrimaryPart (copy), v14 (copy), v15 (copy), v16 (copy), InExpo (copy), Linear (copy), OutExpo (copy), default (copy), WeldUtil (copy)
        default(2, OutExpo, function(p7) -- line: 92
            -- upvalues: clone2 (copy)
            if clone2.PrimaryPart then
                clone2:PivotTo(p7)
            end
        end, PrimaryPart.CFrame, p6):Wait()

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = false
            end
        end

        WeldUtil:weldParts(clone.PrimaryPart, PrimaryPart)
        task.wait(2)
        PrimaryPart.Anchored = false
        v14.Force = Vector3.new(0, -1000 * PrimaryPart.AssemblyMass, 0)
        default(2, Linear, function(p8) -- line: 106
            -- upvalues: v6 (copy)
            v6.WorldPosition = p8
        end, v6.WorldPosition, v6.WorldPosition + Vector3.new(0, 300, 0))
        default(0.7, InExpo, function(p9) -- line: 113
            -- upvalues: clone (copy), PrimaryPart (copy), v15 (copy), v16 (copy)
            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant.Transparency = p9
                end
            end

            PrimaryPart.Transparency = p9

            if p9 > 0.5 then
                v15.Visible = false
                v16.Visible = false
            end
        end, 0, 1)
    end)

    return v5
end

return self
