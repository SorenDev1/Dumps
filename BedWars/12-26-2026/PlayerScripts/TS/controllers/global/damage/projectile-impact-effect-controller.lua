-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "ProjectileImpactEffectController"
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
    p1.Name = "ProjectileImpactEffectController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: default (copy), GameQueryUtil (copy), SyncEventPriority (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), ProjectileMeta (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    task.spawn(function() -- line: 34
        -- upvalues: p2 (copy), default (copy), GameQueryUtil (copy), ReplicatedStorage (copy), Workspace (copy)
        local v3 = ReplicatedStorage:WaitForChild("Assets", 10)

        if v3 ~= nil then
            v3 = v3:WaitForChild("Effects", 3)

            if v3 ~= nil then
                v3 = v3:WaitForChild("HitEffect", 3)
            end
        end

        if not v3 then
            default.Warn("[ProjectileImpactEffectController] HitEffect was not available after waiting for it.")

            return nil
        end

        p2.defaultEffectPart = ReplicatedStorage.Assets.Effects.ProjectileImpactDefault:Clone()
        p2.defaultEffectPart.Anchored = true
        p2.defaultEffectPart.Parent = Workspace
        GameQueryUtil:setQueryIgnored(p2.defaultEffectPart, true)
        p2.splashEffectPart = ReplicatedStorage.Assets.Effects.ProjectileImpactSplash:Clone()
        p2.splashEffectPart.Anchored = true
        p2.splashEffectPart.Parent = Workspace
        GameQueryUtil:setQueryIgnored(p2.splashEffectPart, true)
        p2.slimesplashEffectPart = ReplicatedStorage.Assets.Effects.ProjectileImpactSlimeSplash:Clone()
        p2.slimesplashEffectPart.Anchored = true
        p2.slimesplashEffectPart.Parent = Workspace
        GameQueryUtil:setQueryIgnored(p2.slimesplashEffectPart, true)
    end)
    ClientSyncEvents.LocalProjectileImpact:setPriority(SyncEventPriority.MONITOR):connect(function(p3) -- line: 62
        -- upvalues: p2 (copy), ProjectileMeta (copy), EffectUtil (copy)
        local v4 = ProjectileMeta[p3.projectile.Name]

        if not v4.impactParticles or p3.hitEntity ~= nil then
            return
        end

        if v4.impactParticles == "default" and p2.defaultEffectPart then
            if p3.projectile:GetAttribute("IgnoreDefaultImpactEffect") == true then
                return nil
            end

            p2.defaultEffectPart.CFrame = CFrame.new(p3.hitPosition)
            EffectUtil:playEffects({
                p2.defaultEffectPart
            }, nil)
        elseif v4.impactParticles == "splash" and p2.splashEffectPart then
            if p3.projectile:GetAttribute("IgnoreDefaultImpactEffect") == true then
                return nil
            end

            p2.splashEffectPart.CFrame = CFrame.new(p3.hitPosition)
            EffectUtil:playEffects({
                p2.splashEffectPart
            }, nil, {
                particleMultiplier = 0.5
            })
        elseif v4.impactParticles == "slime_splash" and p2.slimesplashEffectPart then
            if p3.projectile:GetAttribute("IgnoreDefaultImpactEffect") == true then
                return nil
            end

            p2.slimesplashEffectPart.CFrame = CFrame.new(p3.hitPosition)
            EffectUtil:playEffects({
                p2.slimesplashEffectPart
            }, nil, {
                particleMultiplier = 0.5
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
