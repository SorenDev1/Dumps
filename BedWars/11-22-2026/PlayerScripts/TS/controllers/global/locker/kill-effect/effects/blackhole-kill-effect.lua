-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "BlackholeKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 26
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 30
    -- upvalues: OutExpo (copy), Maid (copy), scaleModel (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ModelUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    task.delay(8, function() -- line: 32
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)
    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Effects.BlackHole:Clone()

    clone2:PivotTo(p6)
    clone2.Parent = Workspace

    for _, descendant in clone2:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    clone2["ring.001"].Color = Color3.fromRGB(170, 0, 170)
    clone2["ring.002"].Color = Color3.fromRGB(177, 167, 255)
    clone2["ring.003"].Color = Color3.fromRGB(255, 89, 89)
    v3:GiveTask(clone2)
    scaleModel(clone2, 0.5)
    scaleModel(clone2, 0.01)
    ModelUtil.tweenModelSize(clone2, 0.5, OutExpo, 100)

    local t4 = {}

    for _, child in clone:GetChildren() do
        if child:IsA("BasePart") then
            for _, child in child:GetChildren() do
                if child:IsA("Motor6D") then
                    child:Destroy()
                end
            end

            child.Anchored = true
            child.CanCollide = false
            child.CanQuery = false
            child.CanTouch = false
            table.insert(t4, {
                goalY = 8,
                part = child,
                offset = math.random() * 1000,
                startY = math.random(),
                seed = math.random() * 1000
            })
        end
    end

    local n1 = 0

    v3:GiveTask(RunService.Heartbeat:Connect(function(p7) -- line: 81
        -- upvalues: p6 (copy), clone2 (copy), t4 (copy), n1 (ref), OutExpo (copy)
        n1 += p7
        clone2:PivotTo(p6 * CFrame.Angles(0, math.rad(n1 * 360), 0))

        for _, v5 in t4 do
            local n2 = 7

            if n1 < 0.5 then
                n2 = OutExpo(n1, 0, 7, 0.5)
            elseif n1 > 5.9 then
                n2 = OutExpo(math.min(n1 - 5.9, 1), 7, -7, 0.1)
            end

            local v11 = Vector3.new(math.sin(n1 * 2 + v5.offset) * n2, 0, math.cos(n1 * 2 + v5.offset) * n2)
            local v15 = Vector3.new(math.noise(n1 * 0.5, 0, v5.seed) * 9, math.noise(n1 * 0.5, 0, -v5.seed) * 15, math.noise(n1 * 0.5, 0, v5.seed + v5.seed) * 9)

            v5.part.CFrame = p6 + (v11 + v15)
        end
    end))
    task.delay(6, function() -- line: 102
        -- upvalues: p3 (copy), clone (copy), clone2 (copy), t4 (copy), OutExpo (copy), ModelUtil (copy)
        p3:hideCharacter(clone)
        table.clear(t4)
        ModelUtil.tweenModelSize(clone2, 0.3, OutExpo, 0)
    end)

    return v3
end

return self
