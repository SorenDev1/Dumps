-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "DismantleKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 28
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 32
    -- upvalues: AudioManager (copy), default (copy), Maid (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()

    task.delay(3, function() -- line: 34
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)
    p5.Archivable = true

    local clone = p5:Clone()

    if clone:FindFirstChild("Humanoid") and clone:FindFirstChild("HumanoidRootPart") then
        clone.Name = "KillEffectCloneLegs"
        clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        clone.HumanoidRootPart.Anchored = true
        clone:PivotTo(p6)
        clone.Parent = Workspace
        v3:GiveTask(clone)

        local clone2 = p5:Clone()

        clone2.Name = "KillEffectCloneUpper"
        clone2.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        clone2.HumanoidRootPart.Anchored = true
        clone2:PivotTo(p6)
        clone2.Parent = Workspace
        v3:GiveTask(clone2)
        KillEffect.hideCharacter(p3, p5)

        local Descendants = clone:GetDescendants()
        local Descendants2 = clone2:GetDescendants()

        local function v4(p7) -- line: 60
            local function v5(p8) -- line: 62
                if p8:IsA("BillboardGui") and p8.Name == "Nametag" then
                    p8:Destroy()
                end
            end

            for v6, v7 in p7 do
                local _ = v6 - 1

                if v7:IsA("BillboardGui") and v7.Name == "Nametag" then
                    v7:Destroy()
                end
            end
        end

        v4(Descendants)
        v4(Descendants2)

        local function v8(p9, p10, p11) -- line: 74
            local function v9(p12) -- line: 85
                -- upvalues: p10 (copy), p11 (copy)
                if not (p12:IsA("BasePart") or p12:IsA("MeshPart")) then
                    local v10 = p12:IsA("Texture") and string.find(p12.Name, "entity-highlight-texture")

                    if v10 ~= 0 and v10 == v10 and v10 or p12:IsA("Highlight") or p12:IsA("Decal") and p12.Name == "face" and not p11 then
                        p12:Destroy()
                    end
                else
                    local Y = p12.Position.Y

                    if if p12.Name == "LowerTorso" then p11 else p12.Name ~= "HumanoidRootPart" and (if p11 then Y < p10 else p10 <= Y) then
                        p12.Transparency = 1
                    end
                end
            end

            for v11, v12 in p9 do
                v9(v12, v11 - 1, p9)
            end
        end

        local PrimaryPart = clone.PrimaryPart
        local PrimaryPart2 = clone2.PrimaryPart

        if not PrimaryPart or not PrimaryPart2 then
            default.Debug("Missing legs or upper primary part", PrimaryPart, PrimaryPart2)
            v3:DoCleaning()
        else
            local v13 = PrimaryPart.Position.Y - PrimaryPart.Size.Y / 2
            local v14 = PrimaryPart2.Position.Y - PrimaryPart2.Size.Y / 2

            v8(Descendants, v13, false)
            v8(Descendants2, v14, true)
            task.spawn(function() -- line: 118
                -- upvalues: p6 (copy), v3 (copy), clone (copy), clone2 (copy), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
                local Animator = clone.Humanoid.Animator
                local Animator2 = clone2.Humanoid.Animator
                local t4 = {
                    (Vector3.new(1, 0, 0)),
                    (Vector3.new(0, 1, 0)),
                    (Vector3.new(0, 0, 1))
                }
                local n1 = 0
                local v15 = false

                while true do
                    local v16 = n1

                    if v15 then
                        n1 += 1
                        v16 = n1
                    else
                        v15 = true
                    end

                    if n1 < 3 then
                        local clone = ReplicatedStorage.Assets.Effects.SlashEffect:Clone()

                        clone.CanCollide = false
                        clone.Anchored = true
                        clone.Parent = Workspace
                        clone.Size *= 3
                        clone.Name = "SlashEffect_" .. tostring(n1)

                        local v17 = t4[n1 + 1] * 3

                        clone:PivotTo(p6 + v17)
                        v3:GiveTask(clone)
                        task.spawn(function() -- line: 146
                            -- upvalues: v16 (ref), clone (copy), v17 (copy), p6 (copy), TweenService (copy)
                            task.wait(v16 * 0.15)
                            TweenService:Create(clone, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                                CFrame = p6 - v17
                            }):Play()
                        end)
                        n1 = v16
                        continue
                    end

                    break
                end

                local v18 = GameAnimationUtil:playAnimation(Animator, AnimationType.DISMANTLE_KILL_EFFECT_LOWER)
                local v19 = GameAnimationUtil:playAnimation(Animator2, AnimationType.DISMANTLE_KILL_EFFECT_UPPER)

                AudioManager:playAudio(GameSound.KILL_EFFECT_SLASH, {
                    position = p6.Position
                })

                if v18 ~= nil then
                    v18:GetMarkerReachedSignal("end"):Connect(function() -- line: 162
                        -- upvalues: v18 (copy)
                        v18:AdjustSpeed(0)
                    end)
                end

                if v19 ~= nil then
                    v19:GetMarkerReachedSignal("end"):Connect(function() -- line: 168
                        -- upvalues: v19 (copy)
                        v19:AdjustSpeed(0)
                    end)
                end

                v3:GiveTask(function() -- line: 172
                    -- upvalues: v18 (copy)
                    if v18 ~= nil then
                        v18:Destroy()
                    end
                end)
                v3:GiveTask(function() -- line: 178
                    -- upvalues: v19 (copy)
                    if v19 ~= nil then
                        v19:Destroy()
                    end
                end)
            end)
        end
    end

    return v3
end

return self
