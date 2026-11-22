-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InExpo, InQuart, Linear, OutExpo = v1.InExpo, v1.InQuart, v1.Linear, v1.OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local v2 = Random.new()
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "AbductionKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 33
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 37
    -- upvalues: RuntimeLib (copy), AudioManager (copy), InExpo (copy), InQuart (copy), Linear (copy), OutExpo (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), t (copy), default (copy), GameSound (copy), KillEffect (copy), v2 (copy)
    local v5 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    v5:GiveTask(clone)
    KillEffect.hideCharacter(p3, p5)
    v5:GiveTask((AudioManager:playAudio(GameSound.UFO_KILL_EFFECT, {
        rollOffMaxDistance = 80,
        position = p6.Position
    })))

    local clone2 = ReplicatedStorage.Assets.Misc.UFO:Clone()
    local Descendants = clone2:GetDescendants()

    local function v6(p7) -- line: 52
        if p7:IsA("BasePart") then
            p7.CanQuery = false
        end
    end

    for v7, v8 in Descendants do
        local _ = v7 - 1

        if v8:IsA("BasePart") then
            v8.CanQuery = false
        end
    end

    clone2:PivotTo(clone:GetPivot() * CFrame.new(0, 50, 0))
    clone2.Parent = Workspace
    v5:GiveTask(clone2)

    local Body = clone2.Body

    Body.Parent = Workspace
    v5:GiveTask(Body)

    local connection = RunService.Heartbeat:Connect(function(_) -- line: 69
        -- upvalues: clone2 (copy), Body (copy)
        local Pivot = Body:GetPivot()
        local v9 = Pivot - Pivot.Position

        Body:PivotTo(CFrame.new(clone2.Main.Position) * CFrame.new(0, math.sin(time() * 2) / 1.5, 0) * v9 * CFrame.Angles(0, 0.05235987755982989, 0))
    end)

    v5:GiveTask(connection)

    local v12 = RuntimeLib.Promise.new(function() -- line: 81
        -- upvalues: clone (copy), clone2 (copy), Body (copy), connection (copy), InExpo (copy), InQuart (copy), Linear (copy), OutExpo (copy), t (copy), default (copy), v2 (copy)
        task.wait(0.15)
        default(0.3, OutExpo, function(p9) -- line: 84
            -- upvalues: clone2 (copy)
            return clone2:PivotTo(p9)
        end, clone2:GetPivot(), clone:GetPivot() * CFrame.new(0, 10, 0)):Wait()

        local Beam = Body:FindFirstChild("Beam")

        if Beam then
            default(0.5, InExpo, function(p10) -- line: 94
                -- upvalues: Beam (copy), Linear (copy)
                Beam.Transparency = Linear(p10, 1, -0.4, 1)
            end, 0, 1):Wait()
        end

        for _, child in clone:GetChildren() do
            local Accessory = child:IsA("Accessory")
            local v15

            if Accessory then
                local Handle = child:FindFirstChild("Handle")

                if t.instanceIsA("BasePart")(Handle) then
                    v15 = Handle
                    Handle.Anchored = true
                    Handle:BreakJoints()
                    task.spawn(function() -- line: 115
                        -- upvalues: v15 (ref), clone2 (copy), InExpo (copy), default (copy), v2 (copy)
                        default(v2:NextNumber(0.2, 0.3), InExpo, function(p11) -- line: 117
                            -- upvalues: v15 (ref)
                            v15.CFrame = p11
                        end, v15.CFrame, clone2:GetPivot() * CFrame.new(v2:NextNumber(-3, 3), v2:NextNumber(1, 2), v2:NextNumber(-3, 3))):Wait()
                        v15:Destroy()
                    end)
                    task.wait(0.1)
                end
            elseif child:IsA("BasePart") and child ~= clone.PrimaryPart then
                v15 = child
                child.Anchored = true
                child:BreakJoints()
                task.spawn(function() -- line: 115
                    -- upvalues: v15 (ref), clone2 (copy), InExpo (copy), default (copy), v2 (copy)
                    default(v2:NextNumber(0.2, 0.3), InExpo, function(p12) -- line: 117
                        -- upvalues: v15 (ref)
                        v15.CFrame = p12
                    end, v15.CFrame, clone2:GetPivot() * CFrame.new(v2:NextNumber(-3, 3), v2:NextNumber(1, 2), v2:NextNumber(-3, 3))):Wait()
                    v15:Destroy()
                end)
                task.wait(0.1)
            end
        end

        task.wait(1)

        if Beam then
            default(0.5, InExpo, function(p13) -- line: 131
                -- upvalues: Beam (copy)
                Beam.Transparency = p13

                return Beam.Transparency
            end, Beam.Transparency, 1):Wait()
        end

        default(0.2, InQuart, function(p14) -- line: 136
            -- upvalues: clone2 (copy)
            return clone2:PivotTo(p14)
        end, clone2:GetPivot(), clone2:GetPivot() * CFrame.new(0, 10, 0)):Wait()
        connection:Disconnect()
        Body:Destroy()
        clone2:Destroy()
        clone:Destroy()
    end)

    v5:GiveTask(function() -- line: 148
        -- upvalues: v12 (copy)
        return v12:cancel()
    end)

    return v5
end

return self
