-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil

return function(_) -- line: 10
    -- upvalues: default (copy), scaleModel (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.PirateTreasure:Clone()

    clone.Parent = Workspace
    scaleModel(clone, 1.25)

    local clone2 = ReplicatedStorage.Assets.Effects.MagicMirrorExplosion:Clone()

    clone2.Parent = clone
    clone2:PivotTo(clone:GetPivot())
    EffectUtil:playEffects({
        clone2
    }, nil, {
        destroyAfterSec = 1
    })

    local function v1(p2) -- line: 21
        -- upvalues: clone (copy), default (copy), ReplicatedStorage (copy), TweenService (copy), EffectUtil (copy)
        local v2 = Color3.fromRGB(255, 79, 79)
        local PrimaryPart = p2.PrimaryPart

        if PrimaryPart then
            local v4 = TweenService:Create(PrimaryPart, TweenInfo.new(0.025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, true), {
                CFrame = PrimaryPart:GetPivot() * CFrame.Angles(0, 0, -0.03490658503988659)
            })
            local v6 = TweenService:Create(PrimaryPart, TweenInfo.new(0.025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, true), {
                CFrame = PrimaryPart:GetPivot() * CFrame.Angles(0, 0, 0.03490658503988659)
            })
            local n1 = 0

            v4:Play()
            v4.Completed:Connect(function() -- line: 47
                -- upvalues: v6 (copy)
                v6:Play()
            end)
            v6.Completed:Connect(function() -- line: 50
                -- upvalues: v4 (copy), n1 (ref)
                n1 += 1

                if n1 == 6 then
                    return nil
                end

                v4:Play()
            end)
        end

        local v7 = p2:WaitForChild("Main", 3)

        if not v7 then
            default.Warn("PirateTreasureOpenStory: \"Main\" did not appear under " .. p2:GetFullName())
        end

        local v8 = if v7 == nil then v7 else v7:WaitForChild("neon", 3)

        if v7 and not v8 then
            default.Warn("PirateTreasureOpenStory: \"neon\" did not appear under " .. v7:GetFullName())
        end

        if v8 then
            TweenService:Create(v8, TweenInfo.new(0.7000000000000001), {
                Color = v2
            }):Play()
        end

        task.delay(0.7000000000000001, function() -- line: 75
            -- upvalues: p2 (copy), v2 (copy), v8 (copy), clone (copy), ReplicatedStorage (copy), TweenService (copy), EffectUtil (copy)
            local v9 = p2:WaitForChild("Main", 3)

            if v9 ~= nil then
                v9 = v9:WaitForChild("Hinge", 3)
            end

            if not v9 then
                return nil
            end

            local WeldConstraint = v9:FindFirstChildWhichIsA("WeldConstraint")

            if WeldConstraint ~= nil then
                WeldConstraint:Destroy()
            end

            v9.Anchored = true

            local v10 = TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
            local t3 = {
                CFrame = v9.CFrame * CFrame.Angles(0.08726646259971647, 0, 0)
            }

            TweenService:Create(v9, v10, t3):Play()

            local clone2 = ReplicatedStorage.Assets.Effects.PulseEffect:Clone()

            clone2.Parent = clone
            clone2:PivotTo(clone:GetPivot())
            clone2.Pulse.Color = ColorSequence.new(v2)
            EffectUtil:playEffects({
                clone2
            }, nil, {
                destroyAfterSec = 1
            })

            if v8 ~= nil then
                v8:Destroy()
            end

            task.delay(2, function() -- line: 109
                -- upvalues: v9 (ref), p2 (copy), TweenService (copy), EffectUtil (copy)
                EffectUtil:enableInstanceEffect(p2)

                local v11 = TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
                local t4 = {
                    CFrame = v9.CFrame * CFrame.Angles(1.7951958020513104, 0, 0)
                }

                TweenService:Create(v9, v11, t4):Play()
            end)
        end)
    end

    task.delay(2, function() -- line: 138
        -- upvalues: clone (copy), v1 (copy)
        v1(clone)
    end)

    return function() -- line: 141
        -- upvalues: clone (copy)
        clone:Destroy()
    end
end
