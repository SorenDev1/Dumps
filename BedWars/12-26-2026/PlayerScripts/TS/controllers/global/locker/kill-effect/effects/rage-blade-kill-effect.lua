-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, TweenService, Workspace = services.ReplicatedStorage, services.RunService, services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "RageBladeKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 32
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    p1.startDistanceAbove = 50
    p1.swordFallTime = 0.5
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 38
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), KillEffect (copy)
    p5.Archivable = true

    local v3 = Maid.new()
    local v4 = p3:createStatue(p5, p6)
    local v5 = v4[1]
    local v6 = v4[2]
    local v7 = p3:getBodyParts(v5)
    local clone = ReplicatedStorage.Assets.Effects.RageBladeKillEffect.RageBlade:Clone()

    clone.Parent = Workspace

    local Position = v5:GetPivot().Position
    local v8 = Vector3.new(0, p3.startDistanceAbove, 0)

    clone:PivotTo(CFrame.new(Position + v8))
    v3:GiveTask(clone)
    v5.Parent = Workspace
    v3:GiveTask(v5)
    KillEffect.hideCharacter(p3, p5)
    make("PointLight", {
        Brightness = 0.3,
        Range = 5,
        Shadows = false,
        Enabled = true,
        Color = Color3.fromRGB(254, 168, 78),
        Parent = v5
    })

    local v9 = AudioManager:playAudio(GameSound.RAGEBLADE_KILL_EFFECT, {
        position = v5:GetPivot().Position,
        category = AudioCategory.COSMETICS
    })

    v3:GiveTask(function() -- line: 67
        -- upvalues: v9 (copy)
        local v10 = v9

        if v9 ~= nil then
            v10 = v9:Destroy()
        end

        return v10
    end)

    local Humanoid = v5:FindFirstChild("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("Animator")
    end

    if Humanoid then
        local v11 = AnimationUtil:playAnimation(Humanoid, GameAnimationUtil:getAssetId(AnimationType.ASCEND), {
            looped = false
        })

        task.delay(0.5, function() -- line: 85
            -- upvalues: v11 (copy)
            if v11 ~= nil then
                v11:AdjustSpeed(0)
            end
        end)
        v3:GiveTask(function() -- line: 91
            -- upvalues: v11 (copy)
            if v11 then
                v11:Destroy()
            end
        end)

        local n1 = 0
        local v12 = false
        local v13 = false
        local Position = clone:GetPivot().Position
        local v14 = Vector3.new(0, p3.startDistanceAbove, 0)
        local v15 = CFrame.new(Position - v14)

        v3:GiveTask(RunService.Heartbeat:Connect(function(p7) -- line: 104
            -- upvalues: p3 (copy), v3 (copy), v5 (copy), v7 (copy), clone (copy), n1 (ref), v12 (ref), v13 (ref), v15 (copy), ReplicatedStorage (copy), Workspace (copy)
            n1 += p7

            if n1 > p3.swordFallTime then
                local Pivot = clone:GetPivot()
                local v17 = (n1 - p3.swordFallTime) / (2 - p3.swordFallTime)
                local v19 = (Pivot * CFrame.Angles(0, 0.5235987755982988 * math.sqrt(v17), 0)):Lerp(v15, (math.sqrt(v17)))

                clone:PivotTo(v19)

                if v13 or (Pivot.Position - v19.Position).Magnitude < 3 then
                    v13 = true

                    for _, v20 in v7 do
                        local v21 = v20.part:GetPivot().Position + v20.velocity * (p7 * 4.5)

                        v20.part:PivotTo(CFrame.new(v21))
                    end

                    if not v12 then
                        v12 = true

                        local clone = ReplicatedStorage.Assets.Effects.RageBladeKillEffect.ExplosionParticles:Clone()

                        clone.Parent = Workspace
                        clone:PivotTo(v5:GetPivot())
                        v3:GiveTask(clone)
                    end
                end
            end

            if n1 > 3 then
                v3:DoCleaning()
            end
        end))
        task.delay(2, function() -- line: 141
            -- upvalues: v6 (copy), TweenService (copy)
            local function v22(p8) -- line: 142
                -- upvalues: TweenService (copy)
                TweenService:Create(p8, TweenInfo.new(0.33), {
                    Transparency = 1
                }):Play()
            end

            for v23, v24 in v6 do
                local _ = v23 - 1

                TweenService:Create(v24, TweenInfo.new(0.33), {
                    Transparency = 1
                }):Play()
            end
        end)
    end

    return v3
end

function self.createStatue(_, p10, p11) -- line: 153
    -- upvalues: TweenService (copy)
    local clone = p10:Clone()

    clone:PivotTo(p11)

    local t4 = {}

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Material = Enum.Material.SmoothPlastic
            TweenService:Create(descendant, TweenInfo.new(0.4), {
                Color = Color3.fromRGB(248, 217, 109)
            }):Play()

            if descendant:IsA("MeshPart") then
                descendant.TextureID = ""
            end

            if descendant.Name == "Head" then
                descendant.Material = Enum.Material.Neon
            end

            table.insert(t4, descendant)
        elseif descendant:IsA("Texture") or descendant:IsA("Shirt") then
            descendant:Destroy()
        end
    end

    return { clone, t4 }
end

function self.getBodyParts(_, p13) -- line: 179
    local v25 = math.random(-6.283185307179586, 6.283185307179586)
    local v26 = math.random() * 5 + 5
    local t5 = {}

    for _, child in p13:GetChildren() do
        if child:IsA("BasePart") then
            for _, child in child:GetChildren() do
                if child:IsA("Motor6D") then
                    child:Destroy()
                end
            end

            child.Anchored = true

            local t6 = {
                part = child
            }
            local Unit = (Vector3.new(3, 10, 0)).Unit
            local v27 = 5 + math.random() * 5
            local v31 = Vector3.new(v26 * math.cos(v25), 5 + 5 * math.random(), v26 * math.sin(v25))
            local Mass = child.Mass

            t6.velocity = Unit * v27 + v31 * Mass
            table.insert(t5, t6)
        end
    end

    return t5
end

return self
