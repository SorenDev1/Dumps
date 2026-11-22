-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local v1 = Color3.fromRGB(115, 115, 115)
local v2 = Color3.fromRGB(74, 74, 74)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "DynamiteKillEffect"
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

function self.onKill(p3, _, p5, _) -- line: 37
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy), v1 (copy), v2 (copy)
    local v5 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.DynamiteBundle:Clone()
    local v6 = clone:WaitForChild("Part", 3)

    if not v6 then
        default.Warn("[DynamiteKillEffect] Missing Part on DynamiteBundle effect")
        clone:Destroy()

        return v5
    end

    local v7 = v6:WaitForChild("SparklerPos1", 3)
    local v8 = v6:WaitForChild("SparklerPos2", 3)

    if not v7 or not v8 then
        default.Warn("[DynamiteKillEffect] Missing sparkler attachments on DynamiteBundle effect")
        clone:Destroy()
    else
        p5.Archivable = true

        local clone2 = p5:Clone()

        clone2.Parent = Workspace
        v5:GiveTask(clone2)
        KillEffect.hideCharacter(p3, p5)

        local Descendants = clone2:GetDescendants()

        local function v9(p7) -- line: 60
            if p7:IsA("Highlight") then
                p7:Destroy()
            end
        end

        for v10, v11 in Descendants do
            local _ = v10 - 1

            if v11:IsA("Highlight") then
                v11:Destroy()
            end
        end

        clone.Parent = Workspace
        clone:PivotTo(clone2:GetPivot() + clone2:GetPivot().LookVector.Unit * 1.2)
        v5:GiveTask(clone)

        local v12 = AudioManager:playAudio(GameSound.SPARKLER_LOOP, {
            looped = true,
            position = clone2:GetPivot().Position,
            category = AudioCategory.COSMETICS
        })

        v5:GiveTask(v12)

        local clone3 = ReplicatedStorage.Assets.Effects.SparklerEffect:Clone()

        clone3.Parent = Workspace
        clone3:PivotTo(v7.WorldCFrame)
        v5:GiveTask(clone3)
        TweenService:Create(clone3, TweenInfo.new(0.9, Enum.EasingStyle.Linear), {
            Position = v8.WorldPosition
        }):Play()

        local v13 = RuntimeLib.Promise.delay(0.9):andThen(function() -- line: 89
            -- upvalues: v5 (copy), clone (copy), clone2 (copy), v12 (copy), clone3 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy), v1 (copy), v2 (copy)
            local clone4 = ReplicatedStorage.Assets.Effects.DynamiteExplosion:Clone()

            clone4.Parent = Workspace
            clone4:PivotTo(clone2:GetPivot())
            v5:GiveTask(clone4)
            v5:GiveTask(AudioManager:playAudio(GameSound.INVISIBLE_LANDMINE_EXPLOSION, {
                volumeMultiplier = 0.8,
                position = clone2:GetPivot().Position,
                category = AudioCategory.COSMETICS
            }))
            EffectUtil:playEffects(clone4:GetDescendants(), nil, {
                destroyAfterSec = 4
            })
            v12:Destroy()
            clone3:Destroy()
            clone:Destroy()

            local t4 = {}
            local t5 = {}
            local t6 = {}
            local t7 = {}
            local t8 = {}

            for _, descendant in clone2:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.Color = v1
                    table.insert(t4, descendant)

                    if descendant:IsA("MeshPart") and descendant.TextureID ~= "" then
                        descendant.Material = Enum.Material.Plastic
                        descendant.TextureID = ""
                    end

                    if descendant.Name == "LeftHand"
                        or descendant.Name == "LeftFoot"
                        or descendant.Name == "RightHand"
                        or descendant.Name == "RightFoot"
                        or descendant.Name == "UpperTorso"
                        or descendant.Name == "Head" then
                        local clone = ReplicatedStorage.Assets.Effects.DynamiteSmoke:Clone()

                        clone.Parent = descendant
                        clone.Enabled = true
                        clone.LockedToPart = true
                        clone.Acceleration = Vector3.new(0, 5.5, 0)
                        table.insert(t6, clone)
                        v5:GiveTask(clone)
                    end
                elseif descendant:IsA("Texture") or descendant:IsA("Clothing") or descendant:IsA("Decal") then
                    descendant.Color3 = v2

                    if descendant:IsA("Texture") or descendant:IsA("Decal") then
                        table.insert(t5, descendant)
                    end
                elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") then
                    table.insert(t7, descendant)
                elseif descendant:IsA("WeldConstraint") or descendant:IsA("Weld") then
                    table.insert(t8, descendant)
                end
            end

            task.delay(1.25, function() -- line: 145
                -- upvalues: t4 (copy), t5 (copy), t6 (copy), t7 (copy), t8 (copy), clone2 (copy), TweenService (copy)
                local function v14(p8) -- line: 146
                    p8:Destroy()
                end

                for v15, v16 in t7 do
                    local _ = v15 - 1

                    v16:Destroy()
                end

                clone2:BreakJoints()

                local function v17(p9) -- line: 154
                    if p9.Parent ~= nil then
                        p9:Destroy()
                    end
                end

                for v18, v19 in t8 do
                    local _ = v18 - 1

                    if v19.Parent ~= nil then
                        v19:Destroy()
                    end
                end

                local v20 = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                local function v21(p10) -- line: 164
                    task.delay(1, function() -- line: 165
                        -- upvalues: p10 (copy)
                        p10.Enabled = false
                    end)
                end

                for v22, v23 in t6 do
                    local _ = v22 - 1

                    task.delay(1, function() -- line: 165
                        -- upvalues: v23 (copy)
                        v23.Enabled = false
                    end)
                end

                for v24, v25 in t4 do
                    local _ = v24 - 1

                    TweenService:Create(v25, v20, {
                        Transparency = 1
                    }):Play()
                end

                for v26, v27 in t5 do
                    local _ = v26 - 1

                    TweenService:Create(v27, v20, {
                        Transparency = 1
                    }):Play()
                end
            end)
            task.delay(3.4, function() -- line: 191
                -- upvalues: v5 (copy)
                v5:DoCleaning()
            end)
        end)

        v5:GiveTask(function() -- line: 196
            -- upvalues: v13 (copy)
            return v13:cancel()
        end)
    end

    return v5
end

return self
