-- https://lua.expert

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local CreateTrail = require(script.CreateTrail)

return {
    Init = function(_, p2, p3) -- Init | line: 11
        -- upvalues: RunService (copy), TweenService (copy), Debris (copy), CreateTrail (copy)
        local v1 = p3.Frequency or 1e999
        local v2 = p3.Radius or 2
        local v3 = p3.Lifetime or 1e999
        local v4 = p3.Time or 0.45
        local v5 = p3.Offset or 0.05

        for _ = 1, v1 do
            local n1 = 0
            local v6 = p3.Size or 0.275
            local v7 = p3.Color or Color3.fromRGB(255, 255, 255)
            local v8 = p3.Transparency or 0
            local v9 = TweenInfo.new(v4, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1)
            local Part = Instance.new("Part")

            Part.Anchored = true
            Part.CanCollide = false
            Part.CanTouch = false
            Part.CanQuery = false
            Part.CFrame = p2.CFrame * CFrame.new(0, -(p2.Size.Y / 2), 0)
            Part.Size = Vector3.new(1, 1, 1)
            Part.Transparency = 1
            Part.Parent = p2
            TweenService:Create(Part, v9, {
                Orientation = Part.Orientation + Vector3.new(0, 360, 0)
            }):Play()

            local clone = game.ReplicatedStorage.Assets.Effects.SnowConeMachineParticle:Clone()

            clone.Anchored = true
            clone.CanCollide = false
            clone.CanTouch = false
            clone.CanQuery = false
            clone.CFrame = Part.CFrame
            clone.Size = Vector3.new(1, 1, 1)
            clone.Transparency = 1
            clone.Parent = workspace

            local v10 = CreateTrail(clone, v6, v7, v8)
            local connection = RunService.RenderStepped:Connect(function(p4) -- line: 52
                -- upvalues: v2 (copy), v3 (copy), v5 (copy), n1 (ref), Part (copy), clone (copy)
                n1 = (n1 + p4 / v3) % 1

                local v12 = 6.283185307179586 * n1

                Part.CFrame = Part.CFrame * CFrame.new(0, v5, 0)
                clone.CFrame = Part.CFrame * CFrame.Angles(0, v12, 0) * CFrame.new(0, 0, v2)
            end)

            task.wait(1.35)
            clone.Attachment.Snowflake.Enabled = false
            v10.Enabled = false
            Debris:AddItem(Part, 1)
            Debris:AddItem(clone, 1)
            task.wait(1)
            connection:Disconnect()
        end
    end
}
