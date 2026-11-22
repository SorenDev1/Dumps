-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService

return {
    fadeCharacterForProjectileAim = function(p1) -- fadeCharacterForProjectileAim | line: 5
        -- upvalues: Maid (copy), RunService (copy)
        local v1 = Maid.new()
        local t1 = {}
        local n1 = 0

        v1:GiveTask(RunService.RenderStepped:Connect(function(p2) -- line: 9
            -- upvalues: p1 (copy), t1 (copy), n1 (ref)
            n1 += p2

            local v3 = math.clamp(n1 * 3, 0, 0.8)

            for _, descendant in p1:GetDescendants() do
                if descendant:IsA("BasePart") then
                    local LocalTransparencyModifier = descendant.LocalTransparencyModifier
                    local v4 = t1[descendant]

                    if not (v3 <= LocalTransparencyModifier) then
                        descendant.LocalTransparencyModifier = v3

                        if (if v4 == nil then v4 else v4.applied) == LocalTransparencyModifier then
                            LocalTransparencyModifier = v4.original
                        end

                        local t2 = {
                            original = LocalTransparencyModifier
                        }

                        t2.applied = descendant.LocalTransparencyModifier
                        t1[descendant] = t2
                    end
                end
            end
        end))
        v1:GiveTask(function() -- line: 33
            -- upvalues: t1 (copy)
            for v5, v6 in t1 do
                local original, applied = v6.original, v6.applied

                if v5.LocalTransparencyModifier == applied then
                    v5.LocalTransparencyModifier = original
                end
            end
        end)

        return v1
    end
}
