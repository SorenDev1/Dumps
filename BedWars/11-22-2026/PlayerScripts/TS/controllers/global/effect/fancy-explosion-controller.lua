-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MathExtras = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").MathExtras
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InExpo, Linear, OutExpo = v1.InExpo, v1.Linear, v1.OutExpo
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "FancyExplosionController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "FancyExplosionController"
    p1.random = Random.new()
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

self.createExplosion = RuntimeLib.async(function(p3, p4) -- line: 37
    -- upvalues: MathExtras (copy), InExpo (copy), Linear (copy), OutExpo (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy)
    local inDuration = p4.inDuration

    if inDuration == nil then
        inDuration = 0.2
    end

    local outDuration = p4.outDuration

    if outDuration == nil then
        outDuration = 0.5
    end

    local randomSizeOffset = p4.randomSizeOffset

    if randomSizeOffset == nil then
        randomSizeOffset = 10
    end

    local randomPositionOffset = p4.randomPositionOffset

    if randomPositionOffset == nil then
        randomPositionOffset = 2
    end

    local rotationSpeed = p4.rotationSpeed

    if rotationSpeed == nil then
        rotationSpeed = 15
    end

    local v5 = p4.radius + p3.random:NextNumber(-randomSizeOffset, randomSizeOffset)
    local clone = (p4.model or ReplicatedStorage.Assets.Misc.SpiritExplosion):Clone()
    local v6 = CFrame.new(p4.position)
    local v7 = CFrame.new(p3.random:NextNumber(-randomPositionOffset, randomPositionOffset), p3.random:NextNumber(-randomPositionOffset, randomPositionOffset), p3.random:NextNumber(-randomPositionOffset, randomPositionOffset))
    local v9 = CFrame.Angles(0, math.rad((math.random(-360, 360))), 0)

    clone:PivotTo(v6 * v7 * v9)
    clone.Parent = Workspace

    if p4.simpleScaleParent then
        clone:ScaleTo(p4.simpleScaleParent.startScale)
    end

    local connection = RunService.Heartbeat:Connect(function(p5) -- line: 74
        -- upvalues: rotationSpeed (ref), clone (copy)
        clone:PivotTo(clone:GetPrimaryPartCFrame() * CFrame.Angles(0, p5 * rotationSpeed, 0))
    end)
    local Magnitude = clone:GetExtentsSize().Magnitude
    local t4 = {}

    for _, child in clone:GetChildren() do
        if child:IsA("BasePart") then
            t4[child] = {
                size = child.Size,
                position = child.Position,
                transparency = child.Transparency
            }
        end
    end

    local v10 = default(inDuration, OutExpo, function(p6) -- line: 92
        -- upvalues: p4 (copy), v5 (copy), clone (copy), Magnitude (copy), t4 (copy), MathExtras (copy), Linear (copy)
        if p4.simpleScaleParent then
            clone:ScaleTo((MathExtras:lerp(p4.simpleScaleParent.startScale, p4.simpleScaleParent.endScale, p6)))
        else
            for _, child in clone:GetChildren() do
                if child:IsA("BasePart") then
                    local v12 = t4[child]

                    if v12 ~= nil then
                        local v13 = Linear(p6, 1, v5 / Magnitude, 1)

                        child.Position = p4.position:Lerp(v12.position, v13)
                        child.Size = v12.size * v13
                    end
                end
            end
        end
    end, 0, 1)
    local v14 = default(outDuration, InExpo, function(p7) -- line: 110
        -- upvalues: clone (copy), t4 (copy), Linear (copy)
        for _, child in clone:GetChildren() do
            if child:IsA("BasePart") then
                local v15 = t4[child]

                if v15 ~= nil then
                    child.Transparency = Linear(p7, v15.transparency, 1, 1)
                end
            end
        end
    end, 0, 1)

    v10:Wait()
    v14:Wait()
    connection:Disconnect()
    clone:Destroy()
end)
KnitClient.CreateController(self.new())

return nil
