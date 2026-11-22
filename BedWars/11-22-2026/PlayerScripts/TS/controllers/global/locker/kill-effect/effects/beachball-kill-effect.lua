-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local InExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InExpo
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "BeachballKillEffect"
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
    -- upvalues: InExpo (copy), src (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ModelUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local v4 = src.SingleMotor.new(p6.Position.Y)

    v4:onStep(function(p7) -- line: 40
        -- upvalues: p6 (copy), clone (copy)
        clone:PivotTo(p6 * CFrame.new(0, -p7, 0))
    end)
    v3:GiveTask(function() -- line: 46
        -- upvalues: v4 (copy)
        v4:destroy()
    end)

    local clone2 = ReplicatedStorage.Assets.Misc.Beachball:Clone()

    clone2.Parent = Workspace
    v3:GiveTask(clone2)

    local v10 = CFrame.Angles(math.rad((math.random(-360, 360))), math.rad((math.random(-360, 360))), (math.rad((math.random(-360, 360)))))
    local v11 = nil
    local n1 = 0.632

    v3:GiveTask(RunService.Heartbeat:Connect(function(p8) -- line: 59
        -- upvalues: p6 (copy), v4 (copy), clone2 (copy), v10 (copy), v11 (ref), n1 (ref), src (copy)
        n1 += p8

        local v13 = 0.3 ^ math.floor(n1 / 1.2649110640673518) * (40 - (n1 % 1.2649110640673518 - 0.6324555320336759) ^ 2 * 100)
        local v14 = 0.3 ^ ((n1 - 1) / 1.2649110640673518) * 40
        local v15 = v11

        if v15 ~= 0 and v15 == v15 then
            v15 = v15 and v14 < 0.5
        end

        if v15 == 0 or v15 ~= v15 or not v15 then
            v4:setGoal(src.Spring.new((1 - 0.5 ^ math.floor(n1 / 1.2649110640673518)) * 6, {
                dampingRatio = 0.35,
                frequency = 4
            }))
        end

        local v17 = not (v14 < 3)

        if not v17 then
            local v18 = v11 ~= 0

            v18 = v18 and v11 == v11 and v11
            v17 = v18
        end

        if not v17 and v13 < 0.5 then
            v11 = v13
        end

        local new = CFrame.new

        if v11 ~= nil then
            v13 = v11
        end

        clone2:PivotTo(p6 * new(0, v13, 0) * v10)
    end))
    task.delay(4, function() -- line: 81
        -- upvalues: v3 (copy), clone2 (copy), InExpo (copy), ModelUtil (copy)
        ModelUtil.tweenModelSize(clone2, 2, InExpo, 0):andThen(function() -- line: 82
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
    end)

    return v3
end

return self
