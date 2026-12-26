-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, TweenService, Workspace = services.ReplicatedStorage, services.RunService, services.TweenService, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "GenieLampKillEffect"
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
    -- upvalues: RuntimeLib (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.Parent = Workspace
    v3:GiveTask(clone)
    KillEffect.hideCharacter(p3, p5)

    local Descendants = clone:GetDescendants()

    local function v4(p7) -- line: 40
        if p7:IsA("Highlight") then
            p7:Destroy()
        end
    end

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("Highlight") then
            v6:Destroy()
        end
    end

    local clone2 = ReplicatedStorage.Assets.Effects.GenieLamp:Clone()

    clone2.Parent = Workspace
    clone2:PivotTo(clone:GetPivot() + clone:GetPivot().LookVector.Unit * 8)
    v3:GiveTask(clone2)

    local t4 = {}
    local t5 = {}
    local v7 = #t5
    local v8 = clone:FindFirstChild("3DClothing")

    if v8 ~= nil then
        v8 = v8:GetChildren()
    end

    if v8 == nil then
        v8 = {}
    end

    local v9 = #v8

    table.move(v8, 1, v9, v7 + 1, t5)

    local v10 = v7 + v9
    local Children = clone:GetChildren()

    table.move(Children, 1, #Children, v10 + 1, t5)

    for _, v11 in t5 do
        if v11:IsA("BasePart") then
            for _, child in v11:GetChildren() do
                if child:IsA("Motor6D") then
                    child:Destroy()
                end
            end

            v11.Anchored = true
            table.insert(t4, {
                part = v11,
                start = v11:GetPivot()
            })
        end
    end

    if #t4 ~= 0 then
        v3:GiveTask(AudioManager:playAudio(GameSound.GENIE_LAMP_KILL_EFFECT, {
            rollOffMaxDistance = 150,
            rollOffMinDistance = 50,
            playbackSpeedMultiplier = 0.7,
            position = clone2:GetPivot().Position
        }))

        local n1 = -0.75
        local Position = clone2:GetPivot().Position
        local v12 = 1.5 / #t4
        local v13 = v12 * 2
        local v14 = Maid.new()
        local Children = clone2.Cap:GetChildren()

        local function v15(p8) -- line: 103
            -- upvalues: clone2 (copy), v14 (copy), TweenService (copy)
            if not p8:IsA("MeshPart") then
                return
            end

            local v16 = p8:GetPivot().UpVector.Unit * 1.2
            local v17 = TweenService:Create(p8, TweenInfo.new(0.5, Enum.EasingStyle.Bounce), {
                Position = p8.Position + v16
            })

            v17:Play()
            clone2.Cap.Glass.Smoke.Enabled = true
            v14:GiveTask(function() -- line: 111
                -- upvalues: clone2 (copy)
                local Smoke = clone2.Cap.Glass.Smoke

                Smoke.Enabled = false

                return Smoke.Enabled
            end)
            v14:GiveTask(v17)
            v14:GiveTask(function() -- line: 117
                -- upvalues: p8 (copy), v16 (copy), TweenService (copy)
                TweenService:Create(p8, TweenInfo.new(0.5, Enum.EasingStyle.Quart), {
                    Position = p8.Position - v16
                }):Play()
            end)
        end

        for v18, v19 in Children do
            v15(v19, v18 - 1, Children)
        end

        task.delay(2.4, function() -- line: 128
            -- upvalues: v14 (copy)
            return v14:DoCleaning()
        end)
        v3:GiveTask(RunService.Heartbeat:Connect(function(p9) -- line: 131
            -- upvalues: t4 (copy), n1 (ref), Position (copy), v12 (copy), v13 (copy), TweenService (copy)
            n1 += p9

            if n1 < 0 then
                return nil
            end

            local n2 = 0
            local v20 = false

            while true do
                if v20 then
                    n2 += 1
                else
                    v20 = true
                end

                if not (n2 < #t4) then
                    break
                end

                local v21 = t4[n2 + 1]

                if v21.part.Parent ~= nil then
                    local v23 = n1
                    local v24 = math.clamp(v23 - v12 * n2, 0, v13)

                    if v13 <= v24 then
                        v21.part.Transparency = 1

                        local tween = v21.tween

                        if tween ~= nil then
                            tween:Destroy()
                        end

                        v21.part:Destroy()
                    else
                        if v24 > 0.1 and v21.tween == nil then
                            v21.tween = TweenService:Create(v21.part, TweenInfo.new(v13 * 2, Enum.EasingStyle.Linear), {
                                Size = v21.part.Size * 0.5
                            })
                            v21.tween:Play()
                        end

                        local v25 = v24 / v13
                        local v27 = math.sin(v25 * 3)
                        local v30 = Vector3.new(0, math.pow(v25 * 2 - 1, 2) * -1 + 1, v27) * 5
                        local v31 = (Position - v21.start.Position) * v25 + v30

                        v21.part.CFrame = v21.start + v31
                    end
                end
            end
        end))
        RuntimeLib.Promise.delay(3):andThen(function() -- line: 178
            -- upvalues: v3 (copy)
            return v3:DoCleaning()
        end)
    end

    return v3
end

return self
