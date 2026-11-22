-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "LightningStrikeBedBreakController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.LIGHTNING_STRIKE)
    p1.Name = "LightningStrikeBedBreakController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6) -- line: 30
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), Workspace (copy)
    local v3 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p6)

    v3:PivotTo(p5)
    v3.Parent = Workspace
    p3.maid:GiveTask(v3)

    local clone = ReplicatedStorage.Assets.Effects.LightningCloud:Clone()

    p3.maid:GiveTask(clone)
    clone:PivotTo(p5 + Vector3.new(0, 23.5, 0))
    clone.Parent = Workspace
    p3.maid:GiveTask(task.delay(1.5, function() -- line: 42
        -- upvalues: clone (copy)
        local Descendants = clone:GetDescendants()

        local function v4(p7) -- line: 44
            if p7:IsA("ParticleEmitter") then
                p7.Enabled = false
            end
        end

        for v5, v6 in Descendants do
            local _ = v5 - 1

            if v6:IsA("ParticleEmitter") then
                v6.Enabled = false
            end
        end
    end))
    p3.maid:GiveTask(task.delay(2.5, function() -- line: 53
        -- upvalues: clone (copy)
        clone:Destroy()
        clone.Parent = nil
    end))
    p3.maid:GiveTask(task.delay(0.8, function() -- line: 57
        -- upvalues: p3 (copy), p5 (copy), v3 (copy), KnitClient (copy)
        local n1 = 0
        local v7 = false

        while true do
            if v7 then
                n1 += 1
            else
                v7 = true
            end

            if n1 < 3 then
                p3.maid:GiveTask(KnitClient.Controllers.WizardLightningStrikeController:playLightningEffects(p5.Position + Vector3.new(math.random(-3, 3), -1.5, math.random(-3, 3)), true))
                continue
            end

            break
        end

        v3:Destroy()
    end))
end

KnitClient.CreateController(self.new())

return nil
