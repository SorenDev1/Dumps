-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getArmedTrapCount = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-util").getArmedTrapCount
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "TrapperInventoryController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "TrapperInventoryController"
    p1.enablingAbility = false
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AbilityId (copy), EntityUtil (copy), getArmedTrapCount (copy), ItemType (copy), MatchState (copy)
    KnitController.KnitStart(p2)
    Players.LocalPlayer:GetAttributeChangedSignal("TrapperInventoryExplosives"):Connect(function() -- line: 35
        -- upvalues: p2 (copy)
        return p2:updateDetonateAbility()
    end)
    ClientSyncEvents.CanUseLocalAbility:connect(function(p3) -- line: 38
        -- upvalues: KnitClient (copy), Players (copy), AbilityId (copy), EntityUtil (copy), getArmedTrapCount (copy), ItemType (copy), MatchState (copy)
        if p3.ability ~= AbilityId.TRAPPER_ITEM_DETONATE then
            return nil
        end

        local v3 = Players.LocalPlayer:GetAttribute("TrapperInventoryExplosives") ~= true or Players.LocalPlayer:GetAttribute("Eliminated") == true or KnitClient.Controllers.MatchController:getMatchState() ~= MatchState.RUNNING

        if not v3 then
            local v4 = EntityUtil:getLocalPlayerEntity()

            if v4 ~= nil then
                v4 = v4:isAlive()
            end

            v3 = v4 ~= true or getArmedTrapCount(Players.LocalPlayer, ItemType.EXPLOSIVE_TRAP) == 0
        end

        if v3 then
            p3:setCancelled(true)
        end
    end)
    p2:updateDetonateAbility()
end

self.updateDetonateAbility = RuntimeLib.async(function(p4) -- line: 59
    -- upvalues: RuntimeLib (copy), Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy)
    if p4.enablingAbility then
        return nil
    end

    if Players.LocalPlayer:GetAttribute("TrapperInventoryExplosives") == true then
        if p4.detonateAbility then
            return nil
        end

        p4.enablingAbility = true
        RuntimeLib.try(function() -- line: 75
            -- upvalues: p4 (copy), RuntimeLib (copy), Flamework (copy), AbilityId (copy), AbilityMeta (copy)
            local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
            local TRAPPER_ITEM_DETONATE = AbilityId.TRAPPER_ITEM_DETONATE
            local t4 = {}

            for v7, v8 in AbilityMeta[AbilityId.TRAPPER_ITEM_DETONATE].triggerConfig do
                t4[v7] = v8
            end

            p4.detonateAbility = RuntimeLib.await(v6:enableAbility(TRAPPER_ITEM_DETONATE, t4))
        end, nil, function() -- line: 83
            -- upvalues: p4 (copy)
            p4.enablingAbility = false
        end)

        if Players.LocalPlayer:GetAttribute("TrapperInventoryExplosives") ~= true then
            p4:updateDetonateAbility()
        end

        return
    end

    local detonateAbility = p4.detonateAbility

    if detonateAbility ~= nil then
        detonateAbility.Destroy()
    end

    p4.detonateAbility = nil

    return nil
end)
KnitClient.CreateController(self.new())

return nil
