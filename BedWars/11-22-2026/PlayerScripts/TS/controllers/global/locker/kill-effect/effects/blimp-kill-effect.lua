-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InSine, OutSine = v1.InSine, v1.OutSine
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "BlimpKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 27
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, _) -- line: 31
    -- upvalues: RuntimeLib (copy), InSine (copy), OutSine (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), WeldUtil (copy), KillEffect (copy)
    local v4 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    v4:GiveTask(clone)
    KillEffect.hideCharacter(p3, p5)

    local v5 = clone:GetPrimaryPartCFrame() * CFrame.new(0, 100, 0)
    local clone2 = ReplicatedStorage.Assets.Misc.ReindeerBlimp:Clone()

    clone2:PivotTo(v5)
    clone2.Parent = Workspace
    v4:GiveTask(clone2)

    local v6 = RuntimeLib.Promise.new(function() -- line: 46
        -- upvalues: clone (copy), v5 (copy), clone2 (copy), InSine (copy), OutSine (copy), default (copy), WeldUtil (copy)
        default(1, OutSine, function(p7) -- line: 47
            -- upvalues: clone2 (copy)
            clone2:PivotTo(p7)
        end, v5, clone:GetPrimaryPartCFrame() * CFrame.new(0.076, 3.698, 0.488)):Wait()
        clone.HumanoidRootPart.Anchored = false
        WeldUtil:weldPartsWithJoint(clone.HumanoidRootPart, clone2.PrimaryPart, "Weld")
        task.wait(0.5)
        default(1, OutSine, function(p8) -- line: 56
            -- upvalues: clone2 (copy)
            clone2:PivotTo(p8)
        end, clone2:GetPrimaryPartCFrame(), clone:GetPrimaryPartCFrame() * CFrame.new(0, 100, 0)):Wait()

        local function v11(p9) -- line: 63
            -- upvalues: clone2 (copy)
            clone2:PivotTo(p9)
        end

        local PrimaryPartCFrame4 = clone2:GetPrimaryPartCFrame()
        local PrimaryPartCFrame5 = clone2:GetPrimaryPartCFrame()
        local v12 = CFrame.new(0, 0, -50)
        local v13 = CFrame.Angles(-0.06981317007977318, 0, 0)

        default(1, InSine, v11, PrimaryPartCFrame4, PrimaryPartCFrame5 * v12 * v13):Wait()
        clone2:Destroy()
        clone:Destroy()
    end)

    v4:GiveTask(function() -- line: 74
        -- upvalues: v6 (copy)
        return v6:cancel()
    end)

    return v4
end

return self
