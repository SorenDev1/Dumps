-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local t1 = {}

function t1.createDebugPart(p1, p2) -- line: 10
    -- upvalues: make (copy), RunService (copy), Workspace (copy)
    if not (if p2 == nil then p2 else p2.showOutsideOfStudio) and not RunService:IsStudio() then
        return nil
    end

    local v1 = if p2 == nil then p2 else p2.name

    if v1 == nil then
        v1 = "DebugPart"
    end

    local t2 = {}

    t2.Name = v1
    t2.Anchored = true

    local v2 = if p2 == nil then p2 else p2.color

    t2.Color = if v2 == nil then Color3.fromRGB(255, 0, 0) else v2

    local v3 = if p2 == nil then p2 else p2.shape

    t2.Shape = if v3 == nil then Enum.PartType.Ball else v3

    local v4 = if p2 == nil then p2 else p2.size

    t2.Size = if v4 == nil then Vector3.new(0.5, 0.5, 0.5) else v4
    t2.CanCollide = false
    t2.Parent = Workspace
    t2.Transparency = if p2 == nil then p2 else p2.transparency
    t2.Position = p1

    local v5 = make("Part", t2)

    if (if p2 == nil then p2 else p2.lifetime) ~= nil then
        local _task = task
        local v6 = if p2 == nil then p2 else p2.lifetime

        _task.delay(v6, function() -- line: 84
            -- upvalues: v5 (copy)
            v5:Destroy()
        end)
    end

    return v5
end

function t1.createDebugLine(p3, p4, p5) -- line: 91
    -- upvalues: make (copy), RunService (copy), Workspace (copy)
    if not (if p5 == nil then p5 else p5.showOutsideOfStudio) and not RunService:IsStudio() then
        return nil
    end

    local v7 = if p5 == nil then p5 else p5.name

    if v7 == nil then
        v7 = "DebugLine"
    end

    local t3 = {}

    t3.Name = v7
    t3.Attachment0 = make("Attachment", {
        Position = p3
    })
    t3.Attachment1 = make("Attachment", {
        Position = p4
    })
    t3.Parent = Workspace

    local v8 = if p5 == nil then p5 else p5.color

    if v8 == nil then
        v8 = Color3.fromRGB(255, 0, 0)
    end

    t3.Color = ColorSequence.new(v8)
    t3.FaceCamera = true
    t3.Segments = 2
    t3.Brightness = 1
    t3.Transparency = NumberSequence.new(0)
    t3.Width0 = 0.5
    t3.Width1 = 0.5

    local v9 = make("Beam", t3)
    local _task = task
    local v10 = if p5 == nil then p5 else p5.lifetime

    if v10 == nil then
        v10 = 5
    end

    _task.delay(v10, function() -- line: 147
        -- upvalues: v9 (copy)
        v9:Destroy()
    end)

    return v9
end

return {
    VisualDebugUtil = t1
}
