-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MathExtras = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").MathExtras
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ParticleUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "particles", "particle-util").ParticleUtil
local v1 = NumberRange.new(8, 48)
local v2 = NumberRange.new(18, 55)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "BaseWeatherParticleController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 35
    -- upvalues: Maid (copy), KnitController (copy), v1 (copy), v2 (copy)
    KnitController.constructor(p1)
    p1.config = p2
    p1.Name = "BaseWeatherParticleController"
    p1.maid = Maid.new()
    p1.enabled = false
    p1.particleEmitters = {}

    if p1.config.rateMin == nil then
        p1.config.rateMin = 20
    end

    if p1.config.rateMax == nil then
        p1.config.rateMax = 400
    end

    if p1.config.speedMinRange == nil then
        p1.config.speedMinRange = v1
    end

    if p1.config.speedMaxRange == nil then
        p1.config.speedMaxRange = v2
    end

    if p1.config.followOffset == nil then
        p1.config.followOffset = Vector3.new(0, 100, 0)
    end

    if p1.config.particleDistance == nil then
        p1.config.particleDistance = 150
    end
end

function self.KnitStart(p3) -- line: 62
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p3)
end

function self.enable(p4, p5) -- line: 65
    if p4.enabled then
        return nil
    end

    p4.enabled = true
    p4:instantiateParticleParent()
    p4:setIntensity(p5)
    p4:onEnable()
end

function self.disable(p6) -- line: 76
    p6.enabled = false
    p6.maid:DoCleaning()
end

function self.instantiateParticleParent(p7) -- line: 80
    -- upvalues: RunService (copy), Workspace (copy)
    if p7.config.weatherAsset == nil then
        return nil
    end

    p7.particleParent = p7.config.weatherAsset:Clone()

    local Descendants = p7.particleParent:GetDescendants()

    local function v4(p8) -- line: 86
        return p8:IsA("ParticleEmitter")
    end

    local t3 = {}
    local n1 = 0

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("ParticleEmitter") == true then
            n1 += 1
            t3[n1] = v6
        end
    end

    p7.particleEmitters = t3
    p7.maid:GiveTask(function() -- line: 100
        -- upvalues: p7 (copy)
        local particleParent = p7.particleParent

        if particleParent ~= nil then
            particleParent:Destroy()
        end

        p7.particleParent = nil

        local particleEmitters = p7.particleEmitters

        local function v7(p9) -- line: 107
            if p9 ~= nil then
                p9:Destroy()
            end
        end

        for v8, v9 in particleEmitters do
            local _ = v8 - 1

            if v9 ~= nil then
                v9:Destroy()
            end
        end

        p7.particleEmitters = {}
    end)
    p7.particleParent.Parent = Workspace

    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 121
        -- upvalues: p7 (copy), connection (ref), Workspace (copy)
        local v10 = not Workspace.CurrentCamera or not p7.particleParent

        if not v10 then
            local particleParent = p7.particleParent

            if particleParent ~= nil then
                particleParent = particleParent.Parent
            end

            v10 = not particleParent
        end

        if v10 then
            connection:Disconnect()

            return nil
        end

        local CFramePosition = Workspace.CurrentCamera.CFrame.Position
        local particleParent = p7.particleParent
        local followOffset = p7.config.followOffset

        particleParent:PivotTo(CFrame.new(CFramePosition + followOffset))
    end)
    p7.maid:GiveTask(function() -- line: 139
        -- upvalues: connection (ref)
        connection:Disconnect()
    end)
end

function self.setIntensity(p10, p11) -- line: 143
    -- upvalues: MathExtras (copy), ParticleUtil (copy)
    if not p10.particleEmitters or #p10.particleEmitters == 0 then
        return nil
    end

    local v11 = math.clamp(p11, 0, 1)
    local v12 = MathExtras:lerp(p10.config.rateMin, p10.config.rateMax, v11)
    local v13 = MathExtras:lerp(p10.config.speedMinRange.Min, p10.config.speedMinRange.Max, v11)
    local v14 = MathExtras:lerp(p10.config.speedMaxRange.Min, p10.config.speedMaxRange.Max, v11)

    for v15, v16 in p10.particleEmitters do
        local _ = v15 - 1

        ParticleUtil.setSpeedAndDistance(v16, v13, v14, p10.config.particleDistance)
        v16.Rate = v12
    end
end

return {
    BaseWeatherParticleController = self
}
