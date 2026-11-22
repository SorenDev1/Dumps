-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "BeeParticle"
    end
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 24
    -- upvalues: Linear (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy)
    p1.maid = Maid.new()
    p1.beeInstance = ReplicatedStorage.Assets.Effects.Bee:Clone()
    p1.beeInstance.Parent = Workspace

    local Descendants = p1.beeInstance:GetDescendants()

    local function v3(p3) -- line: 29
        if not p3:IsA("BasePart") then
            return
        end

        p3.CanCollide = false
        p3.CanQuery = false
        p3.Anchored = true
    end

    for v4, v5 in Descendants do
        local _ = v4 - 1

        if v5:IsA("BasePart") then
            v5.CanCollide = false
            v5.CanQuery = false
            v5.Anchored = true
        end
    end

    local PrimaryPart = p1.beeInstance.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart:FindFirstChild("Trail")
    end

    if PrimaryPart then
        PrimaryPart.Enabled = true
    end

    local AnimationController = p1.beeInstance:FindFirstChildOfClass("AnimationController")

    if AnimationController ~= nil then
        local track = AnimationController:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.BEE_FLAP))

        track.Looped = true
        track:Play()
    end

    p1.maid:GiveTask(p2.AncestryChanged:Connect(function() -- line: 55
        -- upvalues: p1 (copy)
        p1.maid:DoCleaning()
    end))

    local v6 = math.random() * 3
    local v7 = 3.5 + math.random() * 1.5
    local v8 = math.random() * 10
    local v9 = false
    local connection = RunService.Heartbeat:Connect(function(p4) -- line: 63
        -- upvalues: p1 (copy), p2 (copy), v6 (copy), v7 (copy), v8 (ref)
        v8 += p4

        local PrimaryPart = p2.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.CFrame
        end

        if not PrimaryPart then
            p1.maid:DoCleaning()

            return nil
        end

        local v16 = PrimaryPart * Vector3.new(math.sin(v8 * 1.5) * v7, v6 + math.sin(v8 * 2.5) * 3, math.cos(v8 * 1.5) * v7)
        local LookVector = PrimaryPart.LookVector
        local v17 = CFrame.new(v16, v16 + LookVector)

        if (p1.beeInstance.PrimaryPart.Position - v17.Position).Magnitude > 20 then
            p1.beeInstance:PivotTo(v17)

            return nil
        end

        p1.beeInstance:PivotTo(p1.beeInstance.PrimaryPart.CFrame:Lerp(v17, 4.5 * p4))
    end)

    p1.maid:GiveTask(function() -- line: 101
        -- upvalues: p1 (copy), v9 (ref), connection (copy), Linear (copy), default (copy)
        v9 = true

        local Descendants = p1.beeInstance:GetDescendants()

        local function v18(p5) -- line: 104
            -- upvalues: Linear (copy), default (copy)
            if p5:IsA("BasePart") then
                local Transparency = p5.Transparency

                default(0.9, Linear, function(p6) -- line: 107
                    -- upvalues: p5 (copy), Transparency (copy)
                    p5.Transparency = (1 - p6) * Transparency + p6 * 1
                end)
            end
        end

        for v19, v20 in Descendants do
            local _ = v19 - 1

            if v20:IsA("BasePart") then
                local Transparency = v20.Transparency

                default(0.9, Linear, function(p7) -- line: 107
                    -- upvalues: v20 (copy), Transparency (copy)
                    v20.Transparency = (1 - p7) * Transparency + p7 * 1
                end)
            end
        end

        task.delay(1, function() -- line: 115
            -- upvalues: p1 (copy), connection (copy)
            connection:Disconnect()
            p1.beeInstance:Destroy()
        end)
    end)
end

function self.Destroy(p8) -- line: 121
    p8.maid:DoCleaning()
end

return {
    BeeParticle = self
}
