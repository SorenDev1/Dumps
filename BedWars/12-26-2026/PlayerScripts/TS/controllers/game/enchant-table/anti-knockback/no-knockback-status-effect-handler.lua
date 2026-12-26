-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutExpo, OutExpo = v1.InOutExpo, v1.OutExpo
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientStatusEffectHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "status-effect", "handlers", "client-status-effect-handler").ClientStatusEffectHandler
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "effect", "vignette", "vignette-meta").VignetteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "NoKnockbackStatusEffectHandler"
    end,
    __index = ClientStatusEffectHandler
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 35
    -- upvalues: ClientStatusEffectHandler (copy)
    ClientStatusEffectHandler.constructor(p1, ...)
end

function self.onApply(p2, p3, _) -- line: 38
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), InOutExpo (copy), OutExpo (copy), default (copy), scaleModel (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), VignetteType (copy), GameSound (copy), ModelUtil (copy)
    local v4 = p3 == Players.LocalPlayer.Character and Players.LocalPlayer.Character
    local USE_SMOKE_CHARGE = GameSound.USE_SMOKE_CHARGE
    local PrimaryPart

    if not v4 then
        PrimaryPart = p3.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end
    end

    AudioManager:playAudio(USE_SMOKE_CHARGE, {
        position = PrimaryPart
    })

    local clone = ReplicatedStorage.Assets.Effects.AntiKnockbackBubble:Clone()

    clone:PivotTo(p3.HumanoidRootPart.CFrame)
    scaleModel(clone, 0.1)
    clone.Parent = Workspace
    ModelUtil.tweenModelSize(clone, 0.2, InOutExpo, 10)

    for _, child in clone:GetChildren() do
        if child:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(child, true)
        end
    end

    if v4 then
        p2:updateShieldTransparency(clone, KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective())
        p2.maid:GiveTask(KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(p5) -- line: 69
            -- upvalues: p2 (copy), clone (copy)
            p2:updateShieldTransparency(clone, p5)
        end))
        KnitClient.Controllers.VignetteController:createVignette(VignetteType.ANTI_KNOCKBACK)
        p2.maid:GiveTask(function() -- line: 73
            -- upvalues: KnitClient (copy), VignetteType (copy)
            KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.ANTI_KNOCKBACK)
        end)
    end

    local n1 = 0

    p2.maid:GiveTask(RunService.Heartbeat:Connect(function(p6) -- line: 79
        -- upvalues: p3 (copy), clone (copy), n1 (ref), default (copy)
        n1 += p6

        local HumanoidRootPart = p3.HumanoidRootPart

        if HumanoidRootPart == nil then
            return nil
        end

        if clone.PrimaryPart == nil then
            default.Error("Shield effect has no primary part")

            return nil
        end

        clone:PivotTo(CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(n1 * -0.6, n1 * 1.5, n1 * -0.6))

        local v5 = CFrame.new(clone.Shields.Position)
        local v6 = CFrame.Angles(0, n1 * 2, 0)

        clone.Shields.CFrame = v5 * v6
    end))
    p2.maid:GiveTask(function() -- line: 97
        -- upvalues: clone (copy), OutExpo (copy), ModelUtil (copy)
        ModelUtil.tweenModelSize(clone, 0.15, OutExpo, 0):andThen(function() -- line: 99
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

function self.onRemove(_, _, _) -- line: 105
end

function self.updateShieldTransparency(_, p11, p12) -- line: 107
    local v7 = if p12 == 0 then 1 else 0

    for _, child in p11:GetChildren() do
        if child:IsA("BasePart") then
            child.LocalTransparencyModifier = v7
        end
    end
end

return {
    NoKnockbackStatusEffectHandler = self
}
