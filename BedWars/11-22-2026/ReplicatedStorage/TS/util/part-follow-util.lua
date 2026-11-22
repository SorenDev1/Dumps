-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local t1 = {}

function t1.startFollowing(p1, p2, p3, p4, p5, p6) -- line: 8
    -- upvalues: Maid (copy), RunService (copy)
    local v1 = p5

    if p5 == nil then
        v1 = true
    end

    local v2 = Maid.new()

    p1.Anchored = true

    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 15
        -- upvalues: v1 (ref), p1 (copy), p2 (copy), p3 (copy), p4 (copy), p6 (copy), connection (ref)
        if not p1 or not p2 or p1.Parent == nil or p2.Parent == nil then
            connection:Disconnect()

            return nil
        end

        local Position = p2:GetPivot().Position
        local v3 = if v1 then Position + p3 else (p2:GetPivot() * CFrame.new(p3)).Position
        local Rotation = p1:GetPivot().Rotation

        if p4 then
            Rotation = if p6 ~= nil then (p2:GetPivot() * CFrame.Angles(math.rad(p6.X), math.rad(p6.Y), (math.rad(p6.Z)))).Rotation else p2:GetPivot().Rotation
        end

        local LookVector = Rotation.LookVector

        p1:PivotTo((CFrame.new(v3, v3 + LookVector)))
    end)
    v2:GiveTask(function() -- line: 52
        -- upvalues: connection (ref)
        return connection:Disconnect()
    end)

    return v2
end

return {
    PartFollowUtil = t1
}
