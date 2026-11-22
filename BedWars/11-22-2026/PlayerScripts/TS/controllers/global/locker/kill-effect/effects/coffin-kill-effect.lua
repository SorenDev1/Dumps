-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutExpo, OutExpo, OutQuart, SoftSpring = v1.InOutExpo, v1.OutExpo, v1.OutQuart, v1.SoftSpring
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "CoffinKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 31
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 35
    -- upvalues: RuntimeLib (copy), AudioManager (copy), InOutExpo (copy), OutExpo (copy), OutQuart (copy), SoftSpring (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), ModelUtil (copy), KillEffect (copy)
    local v4 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    v4:GiveTask(clone)

    local Pivot = clone:GetPivot()

    v4:GiveTask(AudioManager:playAudio(GameSound.COFFIN_KILL_EFFECT, {
        rollOffMaxDistance = 80,
        position = p6.Position
    }))
    KillEffect.hideCharacter(p3, p5)

    local clone2 = ReplicatedStorage.Assets.Misc.Coffin:Clone()

    clone2:PivotTo(Pivot * CFrame.new(0, -10, 8))
    clone2.Parent = Workspace
    v4:GiveTask(clone2)

    local v5 = RuntimeLib.Promise.new(function() -- line: 54
        -- upvalues: clone (copy), Pivot (copy), clone2 (copy), InOutExpo (copy), OutExpo (copy), OutQuart (copy), SoftSpring (copy), default (copy), ModelUtil (copy)
        default(0.4, OutExpo, function(p7) -- line: 56
            -- upvalues: clone2 (copy)
            return clone2:PivotTo(p7)
        end, clone2:GetPivot(), Pivot * CFrame.new(0, -3 + clone2.PrimaryPart.Size.Y / 2, 8)):Wait()
        task.wait(0.2)

        local Door = clone2:FindFirstChild("Door")
        local v8 = if Door == nil then Door else Door.CFrame

        if Door then
            default(0.4, SoftSpring, function(p8) -- line: 71
                -- upvalues: Door (copy)
                Door.CFrame = p8
            end, v8, v8 * CFrame.new(0, 0, -3) * CFrame.Angles(0, -0.3490658503988659, 0)):Wait()
        end

        local function v12(p9) -- line: 80
            -- upvalues: clone (copy)
            return clone:PivotTo(p9)
        end

        local Pivot3 = clone2:GetPivot()
        local v13 = CFrame.new(0, 3, 0)
        local v14 = CFrame.Angles(1.5707963267948966, 0, 0)

        default(0.3, OutExpo, v12, Pivot, Pivot3 * v13 * v14):Wait()
        task.wait(0.1)

        local function v15(p10) -- line: 89
            -- upvalues: clone (copy)
            return clone:PivotTo(p10)
        end

        local Pivot4 = clone:GetPivot()
        local Pivot5 = clone2:GetPivot()
        local v16 = CFrame.new(0, -1, 0)
        local v17 = CFrame.Angles(1.5707963267948966, 0, 0)

        default(0.3, OutQuart, v15, Pivot4, Pivot5 * v16 * v17):Wait()
        task.wait(0.25)

        if Door then
            default(0.3, SoftSpring, function(p11) -- line: 100
                -- upvalues: Door (copy)
                Door.CFrame = p11
            end, clone2.Door.CFrame, v8):Wait()
        end

        task.wait(0.4)
        clone:Destroy()
        ModelUtil.tweenModelSize(clone2, 0.1, InOutExpo, 0):await()
        clone2:Destroy()
    end)

    v4:GiveTask(function() -- line: 112
        -- upvalues: v5 (copy)
        return v5:cancel()
    end)

    return v4
end

return self
