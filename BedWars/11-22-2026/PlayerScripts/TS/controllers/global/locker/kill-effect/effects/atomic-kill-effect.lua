-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InExpo, OutExpo = v1.InExpo, v1.OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect

local function v2(p1, p2, p3) -- line: 18
    -- upvalues: TweenService (copy)
    local v3 = TweenService:Create(p1, TweenInfo.new(p3), {
        Color = p2
    })

    v3:Play()

    return v3
end

local function v4(p4, p5) -- line: 25
    -- upvalues: TweenService (copy)
    local n1 = 0
    local v5 = false

    while true do
        if v5 then
            n1 += 1
        else
            v5 = true
        end

        if n1 < #p5 then
            local color, time = p5[n1 + 1].color, p5[n1 + 1].time

            TweenService:Create(p4, TweenInfo.new(time), {
                Color = color
            }):Play()
            task.wait(p5[n1 + 1].time)
            continue
        end

        break
    end
end

local t1 = {
    {
        time = 0.3,
        color = Color3.fromRGB(194, 212, 250)
    },
    {
        time = 0.3,
        color = Color3.fromRGB(13, 105, 172)
    },
    {
        time = 0.5,
        color = Color3.fromRGB(51, 92, 168)
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 57
        return "AtomicKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 63
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p6, p7) -- line: 67
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p6, p7)
    KillEffect.setPlayDefaultKillEffect(p6, false)
end

function self.onKill(p8, _, p10, p11) -- line: 71
    -- upvalues: default (copy), AudioManager (copy), InExpo (copy), OutExpo (copy), Maid (copy), make (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default2 (copy), GameSound (copy), ModelUtil (copy), KillEffect (copy), v4 (copy), t1 (copy)
    local v8 = Maid.new()

    p10.Archivable = true

    local clone = p10:Clone()

    clone:PivotTo(p11)

    local clone2 = ReplicatedStorage.Assets.Effects.AtomicBall:Clone()
    local v9 = clone2:WaitForChild("Frame", 3)

    if v9 then
        local v10 = clone2:WaitForChild("Container", 3)

        if v10 then
            clone2.PrimaryPart = v9
            clone2.Parent = Workspace
            v8:GiveTask(clone2)
            clone2:PivotTo(clone:GetPivot())
            clone.Parent = Workspace
            v8:GiveTask(clone)

            local t5 = {}

            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("BasePart") then
                    table.insert(t5, descendant)
                end
            end

            KillEffect.hideCharacter(p8, p10)
            make("PointLight", {
                Brightness = 0.3,
                Range = 5,
                Shadows = false,
                Enabled = true,
                Color = Color3.fromRGB(191, 222, 255),
                Parent = clone
            })

            local v11 = AudioManager:playAudio(GameSound.ATOMIC_SHRINK, {
                position = clone:GetPivot().Position
            })

            v8:GiveTask(function() -- line: 116
                -- upvalues: v11 (copy)
                if v11 then
                    v11:Destroy()
                end
            end)

            local Children = v10:GetChildren()

            local function v12(p12) -- line: 122
                return p12:IsA("BasePart")
            end

            local t6 = {}
            local n2 = 0

            for v13, v14 in Children do
                local _ = v13 - 1

                if v14:IsA("BasePart") == true then
                    n2 += 1
                    t6[n2] = v14
                end
            end

            for _, v15 in t6 do
                task.delay(0.7000000000000001, function() -- line: 140
                    -- upvalues: v15 (copy), v4 (copy), t1 (copy)
                    v4(v15, t1)
                end)
            end

            local Pivot = clone2:GetPivot()
            local Pivot2 = clone:GetPivot()

            default2(0.8, OutExpo, function(p13) -- line: 147
                -- upvalues: clone2 (copy)
                clone2:PivotTo(p13)
            end, Pivot, Pivot * CFrame.Angles(0, 5.235987755982989, 0)):Play()
            default2(0.8, OutExpo, function(p14) -- line: 152
                -- upvalues: clone (copy)
                clone:PivotTo(p14)
            end, Pivot2, Pivot2 + Vector3.new(0, 0.3, 0)):Play()
            ModelUtil.tweenModelSize(clone2, 0.8, OutExpo, 3.3)

            for _, v19 in t6 do
                TweenService:Create(v19, TweenInfo.new(0.8), {
                    Transparency = 0
                }):Play()
            end

            task.delay(0.8, function() -- line: 165
                -- upvalues: clone (copy), clone2 (copy), v9 (copy), t5 (copy), t6 (copy), InExpo (copy), TweenService (copy), default2 (copy), ModelUtil (copy)
                ModelUtil.tweenModelSize(clone2, 0.75, InExpo, 0)
                ModelUtil.tweenModelSize(clone, 0.75, InExpo, 0.1)

                for _, descendant in clone:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        TweenService:Create(descendant, TweenInfo.new(0.5), {
                            Color = Color3.fromRGB(120, 173, 252)
                        }):Play()
                        descendant.Material = Enum.Material.Neon
                    end

                    if descendant:IsA("MeshPart") then
                        descendant.TextureID = ""
                    elseif descendant:IsA("Texture") or descendant:IsA("Shirt") then
                        descendant:Destroy()
                    end
                end

                default2(0.75, InExpo, function(p15) -- line: 183
                    -- upvalues: clone2 (copy)
                    clone2:PivotTo(p15)
                end, clone2:GetPivot(), clone2:GetPivot() * CFrame.Angles(0, -5.235987755982989, 0)):Play()

                local function v22(p16) -- line: 190
                    -- upvalues: TweenService (copy)
                    TweenService:Create(p16, TweenInfo.new(0.75), {
                        Transparency = 1
                    }):Play()
                end

                for v23, v24 in t5 do
                    local _ = v23 - 1

                    TweenService:Create(v24, TweenInfo.new(0.75), {
                        Transparency = 1
                    }):Play()
                end

                TweenService:Create(v9, TweenInfo.new(0.75), {
                    Transparency = 0.25
                }):Play()

                for _, v25 in t6 do
                    TweenService:Create(v25, TweenInfo.new(0.75), {
                        Transparency = 0.5
                    }):Play()
                end
            end)
            task.delay(1.55, function() -- line: 208
                -- upvalues: t6 (copy), TweenService (copy)
                local function v26(p17) -- line: 209
                    -- upvalues: TweenService (copy)
                    TweenService:Create(p17, TweenInfo.new(0.3), {
                        Transparency = 1
                    }):Play()
                end

                for v27, v28 in t6 do
                    local _ = v27 - 1

                    TweenService:Create(v28, TweenInfo.new(0.3), {
                        Transparency = 1
                    }):Play()
                end
            end)
            task.delay(2, function() -- line: 218
                -- upvalues: v8 (copy)
                v8:DoCleaning()
            end)
        else
            default.Warn("[AtomicKillEffect] Missing Container on AtomicBall effect")
            clone2:Destroy()
            clone:Destroy()
        end
    else
        default.Warn("[AtomicKillEffect] Missing Frame on AtomicBall effect")
        clone2:Destroy()
        clone:Destroy()
    end

    return v8
end

return self
