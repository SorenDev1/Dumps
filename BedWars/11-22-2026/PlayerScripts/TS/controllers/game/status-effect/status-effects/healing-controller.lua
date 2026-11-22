-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage = services.CollectionService, services.Players, services.ReplicatedStorage
local ClientStatusEffectHandler = RuntimeLib.import(script, script.Parent.Parent, "handlers", "client-status-effect-handler").ClientStatusEffectHandler
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "HealingController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HealingController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), ClientStatusEffectHandler (copy), KnitController (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)

    local StatusEffectController = KnitClient.Controllers.StatusEffectController
    local HEAL_OVER_TIME = StatusEffectType.HEAL_OVER_TIME
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 37
            return "Anonymous"
        end,
        __index = ClientStatusEffectHandler
    })

    self.__index = self

    function self.new(...) -- line: 43
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 47
        -- upvalues: ClientStatusEffectHandler (copy)
        ClientStatusEffectHandler.constructor(p3, ...)
    end

    function self.onApply(p4, p5, _) -- line: 50
        -- upvalues: CollectionService (copy), Players (copy), ReplicatedStorage (copy)
        if p5.PrimaryPart == nil then
            return nil
        end

        local v5 = p5 == Players.LocalPlayer.Character
        local UpperTorso = p5:FindFirstChild("UpperTorso")

        if not UpperTorso then
            return nil
        end

        local t7 = {}

        for _, child in ReplicatedStorage.Assets.Effects.Healing:GetChildren() do
            local clone = child:Clone()

            clone.Parent = UpperTorso

            if v5 and (clone:IsA("ParticleEmitter") or clone:IsA("Beam")) then
                CollectionService:AddTag(clone, "FirstPersonHidden")
            end

            table.insert(t7, clone)
        end

        p4.maid:GiveTask(function() -- line: 72
            -- upvalues: t7 (copy)
            local function v6(p7) -- line: 74
                if p7:IsA("ParticleEmitter") then
                    p7.Enabled = false
                    task.delay(3, function() -- line: 77
                        -- upvalues: p7 (copy)
                        p7:Destroy()
                    end)
                else
                    p7:Destroy()
                end
            end

            for v7, v8 in t7 do
                v6(v8, v7 - 1, t7)
            end
        end)
    end

    function self.onRemove(_, _, _) -- line: 89
    end

    StatusEffectController:setHandler(HEAL_OVER_TIME, self)
end

KnitClient.CreateController(self.new())

return nil
