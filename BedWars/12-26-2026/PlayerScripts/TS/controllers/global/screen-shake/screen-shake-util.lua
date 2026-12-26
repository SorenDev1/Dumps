-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ConstantManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ConstantManager
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local v1 = ConstantManager.registerConstants(script, {
    Duration = 0.25,
    Magnitude = 0.4,
    TotalCycles = 5
})
local t1 = {}
local getShakeMagnitude

local function shakeScreenDirection(p1, p2) -- line: 19
    -- upvalues: Linear (copy), Maid (copy), RunService (copy), Workspace (copy), default (copy), v1 (copy), getShakeMagnitude (ref)
    local v2 = Maid.new()
    local n1 = 0
    local v3 = if p2 == nil then p2 else p2.duration

    if v3 == nil then
        v3 = v1.Duration
    end

    local v4 = default(v3, Linear, function(p3) -- line: 30
        -- upvalues: p2 (copy), n1 (ref), getShakeMagnitude (ref)
        local v5 = p2

        if p2 ~= nil then
            v5 = p2.cycles
        end

        n1 = getShakeMagnitude(p3, v5)
    end, 0, 1)

    v2:GiveTask(function() -- line: 38
        -- upvalues: v4 (copy)
        return v4:Cancel()
    end)

    local v6 = "screen-shake" .. tostring(math.random())

    RunService:BindToRenderStep(v6, Enum.RenderPriority.Camera.Value + 3, function() -- line: 42
        -- upvalues: p1 (copy), p2 (copy), n1 (ref), Workspace (copy), v1 (copy)
        if not Workspace.CurrentCamera then
            return nil
        end

        local _CFrame = Workspace.CurrentCamera.CFrame
        local Unit = Vector3.new(p1.X, p1.Y, 0).Unit
        local v8 = p2

        if p2 ~= nil then
            v8 = p2.zMagnitude
        end

        if v8 == nil then
            v8 = 0
        end

        local v9 = Vector3.new(0, 0, v8)
        local v10 = n1
        local v11 = p2

        if p2 ~= nil then
            v11 = p2.magnitude
        end

        if v11 == nil then
            v11 = v1.Magnitude
        end

        local v12 = CFrame.new(_CFrame * ((Unit + v9) * (v10 * v11)))
        local v13 = Workspace.CurrentCamera.CFrame - Workspace.CurrentCamera.CFrame.Position

        Workspace.CurrentCamera.CFrame = v12 * v13
    end)
    v2:GiveTask(function() -- line: 72
        -- upvalues: v6 (copy), RunService (copy)
        return RunService:UnbindFromRenderStep(v6)
    end)
    task.spawn(function() -- line: 75
        -- upvalues: v2 (copy), v4 (copy)
        v4:Wait()
        v2:DoCleaning()
    end)

    return v2
end

t1.shakeScreenDirection = shakeScreenDirection

function getShakeMagnitude(p4, p5) -- line: 82
    -- upvalues: v1 (copy)
    local v14 = if p5 == nil then v1.TotalCycles else p5
    local v15 = p4 * 3.141592653589793 * v14

    return math.sin(v15) / math.pow(v15, 0.5)
end

t1.getShakeMagnitude = getShakeMagnitude

function t1.shake(p6, p7, p8) -- line: 90
    -- upvalues: Workspace (copy), shakeScreenDirection (copy)
    if not Workspace.CurrentCamera then
        return nil
    end

    local v16 = Workspace.CurrentCamera:WorldToScreenPoint(p6)
    local v17 = Workspace.CurrentCamera:WorldToScreenPoint(p6 + p7.Unit)

    return (shakeScreenDirection(Vector2.new(v17.X - v16.X, -(v17.Y - v16.Y)), p8))
end

return {
    ScreenShakeUtil = t1
}
