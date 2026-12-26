-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService

return {
    fadeCharacterForProjectileAim = function(p1) -- fadeCharacterForProjectileAim | line: 5
        -- upvalues: Maid (copy), RunService (copy)
        local v1 = Maid.new()
        local t1 = {}
        local t2 = {}

        local function v2(p2) -- line: 9
            -- upvalues: t2 (copy)
            if p2:IsA("BasePart") then
                t2[p2] = true
            end
        end

        for v3, descendant in (p1:GetDescendants()) do
            local _ = v3 - 1

            if descendant:IsA("BasePart") then
                t2[descendant] = true
            end
        end

        v1:GiveTask(p1.DescendantAdded:Connect(v2))
        v1:GiveTask(p1.DescendantRemoving:Connect(function(p3) -- line: 20
            -- upvalues: t2 (copy)
            if p3:IsA("BasePart") then
                t2[p3] = nil
            end
        end))

        local n1 = 0

        v1:GiveTask(RunService.RenderStepped:Connect(function(p4) -- line: 27
            -- upvalues: t1 (copy), t2 (copy), n1 (ref)
            n1 += p4

            local v5 = math.clamp(n1 * 3, 0, 0.8)

            for v6 in t2 do
                local LocalTransparencyModifier = v6.LocalTransparencyModifier

                if not (v5 <= LocalTransparencyModifier) then
                    local v7 = t1[v6]

                    if v7 then
                        if v7.applied ~= LocalTransparencyModifier then
                            v7.original = LocalTransparencyModifier
                        end
                    else
                        v7 = {
                            original = LocalTransparencyModifier,
                            applied = LocalTransparencyModifier
                        }
                        t1[v6] = v7
                    end

                    v6.LocalTransparencyModifier = v5
                    v7.applied = v6.LocalTransparencyModifier
                end
            end
        end))
        v1:GiveTask(function() -- line: 50
            -- upvalues: t1 (copy)
            for v8, v9 in t1 do
                local original, applied = v9.original, v9.applied

                if v8.LocalTransparencyModifier == applied then
                    v8.LocalTransparencyModifier = original
                end
            end
        end)

        return v1
    end
}
