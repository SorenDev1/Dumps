-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutExpo, Linear = v1.InOutExpo, v1.Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local v2 = Random.new()
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "LanternKillEffect"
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
    -- upvalues: InOutExpo (copy), Linear (copy), Maid (copy), scaleModel (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ModelUtil (copy), KillEffect (copy), v2 (copy)
    local v5 = false
    local v6 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    v6:GiveTask(clone)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)

    local v7 = table.create(10)

    task.spawn(function() -- line: 44
        -- upvalues: p6 (copy), v5 (ref), v7 (copy), scaleModel (copy), ReplicatedStorage (copy), Workspace (copy), v2 (copy)
        local n1 = 0
        local v8 = false

        while true do
            if v8 then
                n1 += 1
            else
                v8 = true
            end

            if n1 < 10 then
                if v5 == true then
                    break
                end

                local clone = ReplicatedStorage.Assets.Misc.Lantern:Clone()

                clone:PivotTo(p6 * CFrame.new(v2:NextNumber(-20, 20), -4, v2:NextNumber(20, -20)))
                scaleModel(clone, 0.5 - v2:NextNumber(0, 0.15))

                local v9, v10, v11 = clone.Lamp.Color:ToHSV()

                clone.Lamp.Color = Color3.fromHSV(math.clamp(v9 + v2:NextNumber(-0.01, 0.01), 0, 1), math.clamp(v10 + v2:NextNumber(-0.2, 0.2), 0, 1), (math.clamp(v11 + v2:NextNumber(-0.2, 0.2), 0, 1)))
                clone.Parent = Workspace
                table.insert(v7, {
                    dead = false,
                    elapsedTime = 0,
                    goalYPos = 8,
                    part = clone,
                    origin = clone:GetPrimaryPartCFrame().Position,
                    seed = v2:NextNumber(0, 500),
                    radius = 2 + v2:NextNumber(0, 7),
                    start = v2:NextNumber(0, 0.3) + -4,
                    speed = 1 + v2:NextNumber(0, 1),
                    offset = v2:NextNumber(0, 500)
                })
                task.wait(0.4)
                continue
            end

            break
        end
    end)
    v6:GiveTask(RunService.Heartbeat:Connect(function(p7) -- line: 86
        -- upvalues: p6 (copy), v7 (copy), InOutExpo (copy), Linear (copy), ModelUtil (copy)
        for _, v17 in v7 do
            v17.elapsedTime += p7

            local v22 = p6.Position + Vector3.new(math.sin(v17.elapsedTime * v17.speed + v17.offset) * v17.radius, 0, math.cos(v17.elapsedTime * v17.speed + v17.offset) * v17.radius)
            local v26 = Vector3.new(math.noise(v17.elapsedTime * 0.5, 0, v17.seed) * 3, math.noise(v17.elapsedTime * 0.5, 0, -v17.seed) * 3, math.noise(v17.elapsedTime * 0.5, 0, v17.seed + v17.seed) * 3)
            local v27 = math.noise(v17.elapsedTime * 2, 0, v17.seed) * 0.3
            local v28 = math.noise(v17.elapsedTime, 0, -v17.seed) * 2
            local v29 = math.noise(v17.elapsedTime * 2, 0, v17.seed + v17.seed) * 0.3
            local part = v17.part
            local v31 = Vector3.new(0, Linear(v17.elapsedTime, v17.start, v17.goalYPos, 3), 0)

            part:PivotTo(CFrame.new(v22 + v31 + v26) * CFrame.Angles(v27, v28, v29))

            if v17.elapsedTime > 4 and v17.dead == false then
                v17.dead = true
                ModelUtil.tweenModelSize(v17.part, 0.4, InOutExpo, 0)
            end
        end
    end))
    v6:GiveTask(function() -- line: 108
        -- upvalues: v7 (copy)
        for _, v32 in v7 do
            v32.part:Destroy()
        end
    end)
    v6:GiveTask(function() -- line: 113
        -- upvalues: v5 (ref)
        v5 = true
    end)
    task.delay(8, function() -- line: 116
        -- upvalues: v6 (copy)
        v6:DoCleaning()
    end)

    return v6
end

return self
