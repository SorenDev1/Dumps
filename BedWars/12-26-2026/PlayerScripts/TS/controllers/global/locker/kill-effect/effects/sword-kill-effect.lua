-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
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
local t1 = {
    blade = Color3.fromRGB(0, 170, 255),
    hilt = Color3.fromRGB(54, 123, 190),
    neon = Color3.fromRGB(104, 128, 250)
}
local t2 = {
    blade = Color3.fromRGB(255, 135, 0),
    hilt = Color3.fromRGB(231, 125, 23),
    neon = Color3.fromRGB(250, 132, 112)
}
local t3 = {
    blade = Color3.fromRGB(255, 176, 0),
    hilt = Color3.fromRGB(182, 146, 53),
    neon = Color3.fromRGB(248, 217, 109)
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 53
        return "SwordKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 59
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 63
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 67
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), KillEffect (copy), t2 (copy), t3 (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone:PivotTo(p6)

    local t7 = {}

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

            table.insert(t7, descendant)
        elseif descendant:IsA("Texture") or descendant:IsA("Shirt") then
            descendant:Destroy()
        end
    end

    local clone2 = ReplicatedStorage.Assets.Effects.SwordKillEffect.SwordModel:Clone()

    clone2.Parent = Workspace

    local Position = clone:GetPivot().Position

    clone2:PivotTo(CFrame.new(Position + Vector3.new(0, 9, 0)))
    v3:GiveTask(clone2)
    clone.Parent = Workspace
    v3:GiveTask(clone)
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask((make("PointLight", {
        Brightness = 0.3,
        Range = 5,
        Shadows = false,
        Enabled = true,
        Color = Color3.fromRGB(254, 168, 78),
        Parent = clone
    })))

    local v4 = AudioManager:playAudio(GameSound.HANNAH_UNSHEATH_SWORD, {
        position = clone:GetPivot().Position,
        category = AudioCategory.COSMETICS
    })
    local Humanoid = clone:FindFirstChild("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("Animator")
    end

    local v5 = Humanoid and AnimationUtil:playAnimation(Humanoid, GameAnimationUtil:getAssetId(AnimationType.ASCEND), {
        looped = false
    })

    task.delay(0.5, function() -- line: 124
        -- upvalues: v5 (copy)
        if v5 ~= nil then
            v5:AdjustSpeed(0)
        end
    end)
    v3:GiveTask(function() -- line: 130
        -- upvalues: v4 (copy)
        if v4 then
            v4:Destroy()
        end
    end)
    v3:GiveTask(function() -- line: 135
        -- upvalues: v5 (copy)
        if v5 then
            v5:Destroy()
        end
    end)
    task.delay(0.25, function() -- line: 140
        -- upvalues: clone2 (copy), default (copy), TweenService (copy), t2 (copy), t3 (copy)
        local v6 = clone2:WaitForChild("PrimaryPart", 3)

        if not v6 then
            default.Warn("[SwordKillEffect] Missing PrimaryPart on sword model")

            return nil
        end

        clone2.PrimaryPart = v6

        local v7 = v6:WaitForChild("Blade", 3)
        local v8 = v6:WaitForChild("Hilt", 3)
        local v9 = v6:WaitForChild("Neon", 3)

        if v7 and v8 and v9 then
            local function v10(p7, p8, p9) -- line: 154
                -- upvalues: TweenService (copy)
                local v11 = TweenService:Create(p7, TweenInfo.new(p9), {
                    Color = p8
                })

                v11:Play()

                return v11
            end

            local blade = t2.blade
            local v12 = TweenService:Create(v7, TweenInfo.new(0.4), {
                Color = blade
            })

            v12:Play()
            v12.Completed:Connect(function() -- line: 161
                -- upvalues: v7 (copy), TweenService (copy), t3 (copy)
                local blade = t3.blade

                TweenService:Create(v7, TweenInfo.new(0.6), {
                    Color = blade
                }):Play()
            end)

            local hilt = t2.hilt
            local v13 = TweenService:Create(v8, TweenInfo.new(0.4), {
                Color = hilt
            })

            v13:Play()
            v13.Completed:Connect(function() -- line: 164
                -- upvalues: v8 (copy), TweenService (copy), t3 (copy)
                local hilt = t3.hilt

                TweenService:Create(v8, TweenInfo.new(0.6), {
                    Color = hilt
                }):Play()
            end)

            local neon = t2.neon
            local v14 = TweenService:Create(v9, TweenInfo.new(0.4), {
                Color = neon
            })

            v14:Play()
            v14.Completed:Connect(function() -- line: 167
                -- upvalues: v9 (copy), TweenService (copy), t3 (copy)
                local neon = t3.neon

                TweenService:Create(v9, TweenInfo.new(0.6), {
                    Color = neon
                }):Play()
            end)

            return
        end

        default.Warn("[SwordKillEffect] Missing Blade, Hilt, or Neon on sword model")

        return nil
    end)

    local v15 = AudioManager:playAudio(GameSound.SWORD_SPARKLE, {
        position = clone:GetPivot().Position,
        category = AudioCategory.COSMETICS
    })

    v3:GiveTask(function() -- line: 175
        -- upvalues: v15 (copy)
        if v15 then
            v15:Destroy()
        end
    end)

    local n1 = 0
    local Position2 = clone2:GetPivot().Position
    local v16 = CFrame.new(Position2 - Vector3.new(0, 9, 0))

    v3:GiveTask(RunService.Heartbeat:Connect(function(p10) -- line: 185
        -- upvalues: v3 (copy), clone2 (copy), n1 (ref), v16 (copy)
        n1 += p10

        local v17 = n1 / 2
        local v18 = clone2:GetPivot() * CFrame.Angles(0, 0.5235987755982988 * math.sqrt(v17), 0)

        if n1 > 0.75 then
            v18 = v18:Lerp(v16, (math.sqrt((n1 - 0.75) / 1.25)))
        end

        clone2:PivotTo(v18)

        if n1 > 2 then
            task.delay(1, function() -- line: 197
                -- upvalues: v3 (copy)
                v3:DoCleaning()
            end)
        end
    end))

    local v20 = RuntimeLib.Promise.delay(0.75):andThen(function() -- line: 203
        -- upvalues: v3 (copy), clone (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local clone2 = ReplicatedStorage.Assets.Effects.SwordKillEffect.ExplosionParticles:Clone()

        clone2.Parent = Workspace
        clone2:PivotTo(clone:GetPivot())
        v3:GiveTask(clone2)

        for _, descendant in clone2:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit()
                v3:GiveTask(descendant)
            end
        end

        v3:GiveTask(AudioManager:playAudio(GameSound.FRYING_PAN_HIT, {
            position = clone:GetPivot().Position
        }))
    end)

    v3:GiveTask(function() -- line: 219
        -- upvalues: v20 (copy)
        return v20:cancel()
    end)

    local v21 = RuntimeLib.Promise.delay(0.69):andThen(function() -- line: 223
        -- upvalues: t7 (copy), TweenService (copy)
        local function v22(p11) -- line: 224
            -- upvalues: TweenService (copy)
            TweenService:Create(p11, TweenInfo.new(0.33), {
                Transparency = 1
            }):Play()
        end

        for v23, v24 in t7 do
            local _ = v23 - 1

            TweenService:Create(v24, TweenInfo.new(0.33), {
                Transparency = 1
            }):Play()
        end
    end)

    v3:GiveTask(function() -- line: 234
        -- upvalues: v21 (copy)
        return v21:cancel()
    end)

    return v3
end

return self
