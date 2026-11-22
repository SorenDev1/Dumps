-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local network = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network")
local EntityDamageEventZap, EntityHealEventZap = network.EntityDamageEventZap, network.EntityHealEventZap
local HealType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "heal-type").HealType
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local VignetteType = RuntimeLib.import(script, script.Parent.Parent, "effect", "vignette", "vignette-meta").VignetteType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "DamageController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DamageController"
end

function self.KnitStart(_) -- line: 32
    -- upvalues: KnitClient (copy), Players (copy), EntityDamageEventZap (copy), EntityHealEventZap (copy), HealType (copy), EntityUtil (copy), VignetteType (copy)
    EntityHealEventZap.On(function(p3, _, p5, p6) -- line: 33
        -- upvalues: KnitClient (copy), Players (copy), HealType (copy), EntityUtil (copy), VignetteType (copy)
        if p6 then
            return nil
        end

        if p3.PrimaryPart then
            local v3 = EntityUtil:getPlayerFromEntityInstance(p3)

            if not v3 or v3 ~= Players.LocalPlayer or p5 == HealType.REGEN then
                return nil
            end

            KnitClient.Controllers.VignetteController:createVignette(VignetteType.HEAL)
            task.delay(0.5, function() -- line: 49
                -- upvalues: KnitClient (copy), VignetteType (copy)
                KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.HEAL)
            end)
        end
    end)
    EntityDamageEventZap.On(function(_, _, _, p10) -- line: 54
        if p10 then
            return nil
        end
    end)
end

function self.requestSelfDeath(_, p12) -- line: 60
    -- upvalues: default (copy)
    default.Client:Get("RequestSelfDeath"):SendToServer({
        damageType = p12
    })
end

return {
    DamageController = KnitClient.CreateController(self.new())
}
