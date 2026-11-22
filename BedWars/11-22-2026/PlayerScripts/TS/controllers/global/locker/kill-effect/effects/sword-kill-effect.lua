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

    local v5 = AudioManager:playAudio(GameSound.HANNAH_UNSHEATH_SWORD, {
        position = clone:GetPivot().Position,
        category = AudioCategory.COSMETICS
    })
    local v6 = AnimationUtil:playAnimation(clone:FindFirstChild("Humanoid"):FindFirstChild("Animator"), GameAnimationUtil:getAssetId(AnimationType.ASCEND), {
        looped = false
    })

    task.delay(0.5, function() -- line: 120
        -- upvalues: v6 (copy)
        if v6 ~= nil then
            v6:AdjustSpeed(0)
        end
    end)
    v3:GiveTask(function() -- line: 126
        -- upvalues: v5 (copy)
        if v5 then
            v5:Destroy()
        end
    end)
    v3:GiveTask(function() -- line: 131
        -- upvalues: v6 (copy)
        if v6 then
            v6:Destroy()
        end
    end)
    task.delay(0.25, function() -- line: 136
        -- upvalues: clone2 (copy), default (copy), TweenService (copy), t2 (copy), t3 (copy)
        local v7 = clone2:WaitForChild("PrimaryPart", 3)

        if not v7 then
            default.Warn("[SwordKillEffect] Missing PrimaryPart on sword model")

            return nil
        end

        clone2.PrimaryPart = v7

        local v8 = v7:WaitForChild("Blade", 3)
        local v9 = v7:WaitForChild("Hilt", 3)
        local v10 = v7:WaitForChild("Neon", 3)

        if v8 and v9 and v10 then
            local function v11(p7, p8, p9) -- line: 150
                -- upvalues: TweenService (copy)
                local v12 = TweenService:Create(p7, TweenInfo.new(p9), {
                    Color = p8
                })

                v12:Play()

                return v12
            end

            local blade = t2.blade
            local v13 = TweenService:Create(v8, TweenInfo.new(0.4), {
                Color = blade
            })

            v13:Play()
            v13.Completed:Connect(function() -- line: 157
                -- upvalues: v8 (copy), TweenService (copy), t3 (copy)
                local blade = t3.blade

                TweenService:Create(v8, TweenInfo.new(0.6), {
                    Color = blade
                }):Play()
            end)

            local hilt = t2.hilt
            local v14 = TweenService:Create(v9, TweenInfo.new(0.4), {
                Color = hilt
            })

            v14:Play()
            v14.Completed:Connect(function() -- line: 160
                -- upvalues: v9 (copy), TweenService (copy), t3 (copy)
                local hilt = t3.hilt

                TweenService:Create(v9, TweenInfo.new(0.6), {
                    Color = hilt
                }):Play()
            end)

            local neon = t2.neon
            local v15 = TweenService:Create(v10, TweenInfo.new(0.4), {
                Color = neon
            })

            v15:Play()
            v15.Completed:Connect(function() -- line: 163
                -- upvalues: v10 (copy), TweenService (copy), t3 (copy)
                local neon = t3.neon

                TweenService:Create(v10, TweenInfo.new(0.6), {
                    Color = neon
                }):Play()
            end)

            return
        end

        default.Warn("[SwordKillEffect] Missing Blade, Hilt, or Neon on sword model")

        return nil
    end)

    local v16 = AudioManager:playAudio(GameSound.SWORD_SPARKLE, {
        position = clone:GetPivot().Position,
        category = AudioCategory.COSMETICS
    })

    v3:GiveTask(function() -- line: 171
        -- upvalues: v16 (copy)
        if v16 then
            v16:Destroy()
        end
    end)

    local n1 = 0
    local Position2 = clone2:GetPivot().Position
    local v17 = CFrame.new(Position2 - Vector3.new(0, 9, 0))

    v3:GiveTask(RunService.Heartbeat:Connect(function(p10) -- line: 181
        -- upvalues: v3 (copy), clone2 (copy), n1 (ref), v17 (copy)
        n1 += p10

        local v18 = n1 / 2
        local v19 = clone2:GetPivot() * CFrame.Angles(0, 0.5235987755982988 * math.sqrt(v18), 0)

        if n1 > 0.75 then
            v19 = v19:Lerp(v17, (math.sqrt((n1 - 0.75) / 1.25)))
        end

        clone2:PivotTo(v19)

        if n1 > 2 then
            task.delay(1, function() -- line: 193
                -- upvalues: v3 (copy)
                v3:DoCleaning()
            end)
        end
    end))

    local v21 = RuntimeLib.Promise.delay(0.75):andThen(function() -- line: 199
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

    v3:GiveTask(function() -- line: 215
        -- upvalues: v21 (copy)
        return v21:cancel()
    end)

    local v22 = RuntimeLib.Promise.delay(0.69):andThen(function() -- line: 219
        -- upvalues: t7 (copy), TweenService (copy)
        local function v23(p11) -- line: 220
            -- upvalues: TweenService (copy)
            TweenService:Create(p11, TweenInfo.new(0.33), {
                Transparency = 1
            }):Play()
        end

        for v24, v25 in t7 do
            local _ = v24 - 1

            TweenService:Create(v25, TweenInfo.new(0.33), {
                Transparency = 1
            }):Play()
        end
    end)

    v3:GiveTask(function() -- line: 230
        -- upvalues: v22 (copy)
        return v22:cancel()
    end)

    return v3
end

return self
