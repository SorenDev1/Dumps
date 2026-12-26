-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local getAbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").getAbilityMeta
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "AbilityStatusEffectController"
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
    p1.Name = "AbilityStatusEffectController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: Flamework (copy), getAbilityMeta (copy), v1 (copy), SyncEventPriority (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AbilityId (copy), EntityUtil (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 34
        -- upvalues: Flamework (copy), getAbilityMeta (copy), v1 (copy), Players (copy), AbilityId (copy)
        if p3.entityInstance ~= Players.LocalPlayer.Character then
            return nil
        end

        for _, v4 in v1.values(AbilityId) do
            local v5 = getAbilityMeta(v4).blockingStatusEffects or {}
            local statusEffect = p3.statusEffect

            if table.find(v5, statusEffect) ~= nil then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):blockAbility(v4, "status-effect:" .. p3.statusEffect)
            end
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 46
        -- upvalues: Flamework (copy), getAbilityMeta (copy), v1 (copy), Players (copy), AbilityId (copy)
        if p4.entityInstance ~= Players.LocalPlayer.Character then
            return nil
        end

        for _, v6 in v1.values(AbilityId) do
            local v7 = getAbilityMeta(v6).blockingStatusEffects or {}
            local statusEffect = p4.statusEffect

            if table.find(v7, statusEffect) ~= nil then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):unblockAbility(v6, "status-effect:" .. p4.statusEffect)
            end
        end
    end)
    ClientSyncEvents.CanUseLocalAbility:setPriority(SyncEventPriority.HIGHEST):connect(function(p5) -- line: 58
        -- upvalues: getAbilityMeta (copy), Players (copy), EntityUtil (copy), StatusEffectUtil (copy)
        if p5:isCancelled() then
            return nil
        end

        local v8 = getAbilityMeta(p5.ability)

        if not v8.blockingStatusEffects then
            return nil
        end

        local v9 = EntityUtil:getEntity(Players.LocalPlayer)

        if v9 ~= nil then
            v9 = v9:getInstance()
        end

        if not v9 then
            return nil
        end

        if StatusEffectUtil:hasAnyActive(v9, v8.blockingStatusEffects) then
            p5:setCancelled(true)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
