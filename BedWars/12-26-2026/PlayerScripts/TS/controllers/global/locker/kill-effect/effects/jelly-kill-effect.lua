-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "JellyKillEffect"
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
    -- upvalues: src (copy), default (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), KillEffect (copy)
    default.Debug("Jelly kill effect")

    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    v3:GiveTask(clone)
    clone.Parent = Workspace

    local HipHeight = clone.Humanoid.HipHeight
    local PrimaryPartCFrame = clone:GetPrimaryPartCFrame()

    KillEffect.hideCharacter(p3, p5)

    local clone2 = ReplicatedStorage.Assets.Effects.JellyMonster:Clone()

    clone2:PivotTo(PrimaryPartCFrame)
    v3:GiveTask(clone2)
    clone2.Parent = Workspace

    local v4 = src.GroupMotor.new({
        x = PrimaryPartCFrame.X,
        y = PrimaryPartCFrame.Y - 200,
        z = PrimaryPartCFrame.Z
    })
    local v5 = src.GroupMotor.new({
        x = PrimaryPartCFrame.X,
        y = PrimaryPartCFrame.Y - 200 + 5,
        z = PrimaryPartCFrame.Z
    })
    local v6 = src.GroupMotor.new({
        x = clone2.jelly.Size.X,
        y = clone2.jelly.Size.Y,
        z = clone2.jelly.Size.Z
    })

    v3:GiveTask(function() -- line: 60
        -- upvalues: v4 (copy), v5 (copy), v6 (copy)
        v4:destroy()
        v5:destroy()
        v6:destroy()
    end)

    local v7 = v4:onStep(function(p7) -- line: 65
        -- upvalues: clone2 (copy)
        clone2.RootPart["master_bone.001"].WorldCFrame = CFrame.new(p7.x, p7.y, p7.z)
    end)
    local v8 = v5:onStep(function(p8) -- line: 68
        -- upvalues: clone2 (copy)
        clone2.RootPart["master_bone.001"]["jelly.V"].WorldCFrame = CFrame.new(p8.x, p8.y, p8.z)
    end)
    local v9 = v6:onStep(function(p9) -- line: 71
        -- upvalues: clone2 (copy)
        clone2.jelly.Size = Vector3.new(p9.x, p9.y, p9.z)
    end)

    v3:GiveTask(function() -- line: 74
        -- upvalues: v7 (copy), v8 (copy), v9 (copy)
        v7:disconnect()
        v8:disconnect()
        v9:disconnect()
    end)
    v3:GiveTask(RunService.Heartbeat:Connect(function() -- line: 79
        -- upvalues: p6 (copy), clone (copy), HipHeight (copy), clone2 (copy)
        local TransformedWorldCFrame = clone2.RootPart["master_bone.001"].TransformedWorldCFrame
        local v11 = CFrame.new(0, HipHeight, 0)
        local Position = p6.Position

        clone:PivotTo(TransformedWorldCFrame * v11 * (p6 - Position))
    end))

    local t4 = {
        frequency = 6,
        dampingRatio = 0.6
    }
    local t5 = {
        frequency = 4,
        dampingRatio = 0.3
    }
    local t6 = {
        frequency = 2,
        dampingRatio = 0.6
    }

    v4:setGoal({
        x = src.Spring.new(PrimaryPartCFrame.X, t4),
        y = src.Spring.new(PrimaryPartCFrame.Y - HipHeight - 1, t4),
        z = src.Spring.new(PrimaryPartCFrame.Z, t4)
    })
    v5:setGoal({
        x = src.Spring.new(PrimaryPartCFrame.X, t5),
        y = src.Spring.new(PrimaryPartCFrame.Y + 5 - HipHeight - 1, t5),
        z = src.Spring.new(PrimaryPartCFrame.Z, t5)
    })

    local v12

    v12 = v5:onComplete(function() -- line: 110
        -- upvalues: v3 (copy), PrimaryPartCFrame (copy), v4 (copy), v5 (copy), v6 (copy), t4 (copy), t5 (copy), t6 (copy), v12 (ref), src (copy)
        v12:disconnect()
        v4:setGoal({
            x = src.Spring.new(PrimaryPartCFrame.X, t4),
            y = src.Spring.new(PrimaryPartCFrame.Y + 18, t4),
            z = src.Spring.new(PrimaryPartCFrame.Z, t4)
        })
        v5:setGoal({
            x = src.Spring.new(PrimaryPartCFrame.X, t5),
            y = src.Spring.new(PrimaryPartCFrame.Y + 18 + 5, t5),
            z = src.Spring.new(PrimaryPartCFrame.Z, t5)
        })
        v6:setGoal({
            x = src.Spring.new(0.1, t6),
            y = src.Spring.new(0.1, t6),
            z = src.Spring.new(0.1, t6)
        })

        local v13

        v13 = v5:onComplete(function() -- line: 128
            -- upvalues: v13 (ref), v3 (copy)
            v13:disconnect()
            v3:DoCleaning()
        end)
    end)

    return v3
end

return self
