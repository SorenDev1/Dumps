-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil

local function createBeeEffect(p1, p2) -- line: 13
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v1 = if p1 == nil then p1 else p1.seekingBeeModel

    if v1 == nil then
        v1 = ReplicatedStorage.Assets.Effects.Bee
    end

    local clone = v1:Clone()

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.Anchored = descendant == clone.PrimaryPart
        end
    end

    clone:PivotTo(p2)
    clone.Parent = Workspace

    local AnimationController = clone:FindFirstChildOfClass("AnimationController")

    if AnimationController then
        local track = (AnimationController:FindFirstChildOfClass("Animator") or Instance.new("Animator", AnimationController)):LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.BEE_FLAP))

        track.Looped = true
        track:Play()
    end

    return clone
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "BeeParticle"
    end
})

self.__index = self

function self.new(...) -- line: 51
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, p4) -- line: 55
    -- upvalues: KnitClient (copy), Linear (copy), Maid (copy), RunService (copy), default (copy), createBeeEffect (copy)
    p3.maid = Maid.new()

    local v4 = KnitClient.Controllers.KitSkinController:getCharacterKitSkinMeta(p4)

    if v4 ~= nil then
        v4 = v4.flora
    end

    p3.beeInstance = createBeeEffect(v4, p4:GetPivot())

    local PrimaryPart = p3.beeInstance.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart:FindFirstChildOfClass("Trail")
    end

    if PrimaryPart then
        PrimaryPart.Enabled = true
    end

    p3.maid:GiveTask(p4.AncestryChanged:Connect(function() -- line: 71
        -- upvalues: p3 (copy)
        p3.maid:DoCleaning()
    end))

    local v5 = math.random() * 3
    local v6 = 3.5 + math.random() * 1.5
    local v7 = math.random() * 10
    local v8 = false
    local connection = RunService.Heartbeat:Connect(function(p5) -- line: 79
        -- upvalues: p3 (copy), p4 (copy), v5 (copy), v6 (copy), v7 (ref)
        v7 += p5

        local PrimaryPart = p4.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.CFrame
        end

        if not PrimaryPart then
            p3.maid:DoCleaning()

            return nil
        end

        local v15 = PrimaryPart * Vector3.new(math.sin(v7 * 1.5) * v6, v5 + math.sin(v7 * 2.5) * 3, math.cos(v7 * 1.5) * v6)
        local LookVector = PrimaryPart.LookVector
        local v16 = CFrame.new(v15, v15 + LookVector)

        if (p3.beeInstance.PrimaryPart.Position - v16.Position).Magnitude > 20 then
            p3.beeInstance:PivotTo(v16)

            return nil
        end

        p3.beeInstance:PivotTo(p3.beeInstance.PrimaryPart.CFrame:Lerp(v16, 4.5 * p5))
    end)

    p3.maid:GiveTask(function() -- line: 117
        -- upvalues: p3 (copy), v8 (ref), connection (copy), Linear (copy), default (copy)
        v8 = true

        local Descendants = p3.beeInstance:GetDescendants()

        local function v17(p6) -- line: 120
            -- upvalues: Linear (copy), default (copy)
            if p6:IsA("BasePart") then
                local Transparency = p6.Transparency

                default(0.9, Linear, function(p7) -- line: 123
                    -- upvalues: p6 (copy), Transparency (copy)
                    p6.Transparency = (1 - p7) * Transparency + p7 * 1
                end)
            end
        end

        for v18, v19 in Descendants do
            local _ = v18 - 1

            if v19:IsA("BasePart") then
                local Transparency = v19.Transparency

                default(0.9, Linear, function(p8) -- line: 123
                    -- upvalues: v19 (copy), Transparency (copy)
                    v19.Transparency = (1 - p8) * Transparency + p8 * 1
                end)
            end
        end

        task.delay(1, function() -- line: 131
            -- upvalues: p3 (copy), connection (copy)
            connection:Disconnect()
            p3.beeInstance:Destroy()
        end)
    end)
end

function self.Destroy(p9) -- line: 137
    p9.maid:DoCleaning()
end

return {
    createBeeEffect = createBeeEffect,
    BeeParticle = self
}
