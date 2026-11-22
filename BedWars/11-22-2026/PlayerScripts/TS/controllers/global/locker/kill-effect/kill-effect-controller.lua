-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContentProvider, Players, Workspace = services.ContentProvider, services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local v2 = RuntimeLib.import(script, script.Parent, "effects", "default-kill-effect")
local EntityDeathEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDeathEventZap
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "KillEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "KillEffectController"
    p1.killEffects = {}
    p1.camera = Workspace.CurrentCamera
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: RuntimeLib (copy), KnitClient (copy), v1 (copy), ContentProvider (copy), Players (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), DamageType (copy), getQueueMeta (copy), KillEffectType (copy), v2 (copy), EntityDeathEventZap (copy)
    for _, v5 in v1.values(KillEffectType) do
        local Parent = script.Parent

        if Parent ~= nil then
            Parent = Parent:FindFirstChild("effects")

            if Parent ~= nil then
                Parent = Parent:FindFirstChild(string.gsub(v5, "_", "-") .. "-kill-effect")
            end
        end

        if Parent then
            local v6 = require(Parent)

            p2.killEffects[v5] = v6
        else
            if v5 == KillEffectType.NONE then
            end

            p2.killEffects[v5] = v2
        end
    end

    EntityDeathEventZap.On(function(p3) -- line: 57
        -- upvalues: p2 (copy), RuntimeLib (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), DamageType (copy), getQueueMeta (copy), v2 (copy)
        local MatchController = KnitClient.Controllers.MatchController

        if MatchController ~= nil then
            MatchController = MatchController:getQueueType()
        end

        if MatchController and getQueueMeta(MatchController).disableKillEffects then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.fromEntity)
        local PlayerFromCharacter2 = Players:GetPlayerFromCharacter(p3.entityInstance)

        if ClientSyncEvents.KillEffect:fire(p3.entityInstance, p3.fromEntity):isCancelled() or p3.damageType == DamageType.VOID then
            return nil
        end

        if not (PlayerFromCharacter2 and p3.entityInstance) then
            return
        end

        local entityInstance = p3.entityInstance

        if p3.finalKill and PlayerFromCharacter then
            local KillEffectType = PlayerFromCharacter:GetAttribute("KillEffectType")

            if KillEffectType and PlayerFromCharacter ~= PlayerFromCharacter2 then
                local v7 = p2.killEffects[KillEffectType].new(PlayerFromCharacter)

                v7:onKill(PlayerFromCharacter2, entityInstance, p3.cframe)

                if v7:isPlayDefaultKillEffect() then
                    local v8 = v2.new(PlayerFromCharacter)

                    RuntimeLib.try(function() -- line: 90
                        -- upvalues: p3 (copy), PlayerFromCharacter2 (copy), entityInstance (copy), v8 (copy)
                        v8:onKill(PlayerFromCharacter2, entityInstance, p3.cframe)
                    end, function(p4) -- line: 92
                        warn(p4)
                    end)
                end

                return nil
            end
        end

        local v9 = v2.new(PlayerFromCharacter or PlayerFromCharacter2)

        RuntimeLib.try(function() -- line: 102
            -- upvalues: p3 (copy), PlayerFromCharacter2 (copy), entityInstance (copy), v9 (copy)
            v9:onKill(PlayerFromCharacter2, entityInstance, p3.cframe)
        end, function(p5) -- line: 104
            warn(p5)
        end)
    end)
    ContentProvider:PreloadAsync({ GameAnimationUtil:getAnimation(AnimationType.MIRROR_KILL_EFFECT) })
end

function self.getKillEffects(p6) -- line: 111
    return p6.killEffects
end

KnitClient.CreateController(self.new())

return nil
