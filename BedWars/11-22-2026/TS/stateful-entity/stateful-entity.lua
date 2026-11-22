-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local t1 = {}

function t1.constructor(p1, p2, p3, p4, p5, p6) -- line: 15
    -- upvalues: Maid (copy), RunService (copy), default (copy), SharedSyncEvents (copy), StatefulEntityUtil (copy)
    p1.isFirstStateChange = true
    p1.deathMaid = Maid.new()
    p1.alive = true

    if RunService:IsServer() then
        p1.stateUpdatedRemote = default.Server:Create("EntityStateUpdate")
        p1.actionRequestRemote = default.Server:Create("EntityActionRequest")
    end

    p1.deathMaid:GiveTask(SharedSyncEvents.SharedStatefulEntityDamage:connect(function(p7) -- line: 25
        -- upvalues: p1 (copy), RunService (copy)
        local instance

        if RunService:IsServer() then
            instance = p7.entity:getInstance():GetAttribute("EntityUUID")
        else
            instance = p7.entity.instance

            if instance ~= nil then
                instance = instance:GetAttribute("EntityUUID")
            end
        end

        if instance == p1.entityUUID then
            p1:onEntityDamaged(p7.damage, p7.damageType)
        end
    end))
    p1.deathMaid:GiveTask(SharedSyncEvents.SharedStatefulEntityDeath:connect(function(p8) -- line: 41
        -- upvalues: p1 (copy), RunService (copy)
        local instance

        if RunService:IsServer() then
            instance = p8.entity:getInstance():GetAttribute("EntityUUID")
        else
            instance = p8.entity.instance

            if instance ~= nil then
                instance = instance:GetAttribute("EntityUUID")
            end
        end

        if instance ~= p1.entityUUID then
            return
        end

        p1:onEntityDeath()
        p1.alive = false
        p1.deathMaid:DoCleaning()
    end))
    p1.entityUUID = if p5 == nil then StatefulEntityUtil:generateUUID() else p5
    p1.entityTag = p3
    p1:createGameEntity(p4, p6)

    if RunService:IsClient() then
        p1:handleIncomingStateUpdates()
        p1:handleIncomingActionRequests()
    end

    p1:setEntityState(p2)
end

function t1.setEntityState(p9, p10) -- line: 77
    if not p9.isFirstStateChange then
        p9:sendOutgoingStateUpdate(p10)
    end

    if p9.activeState ~= nil then
        task.spawn(function() -- line: 83
            -- upvalues: p9 (copy)
            return p9:onStateExit(p9.activeState)
        end)
    end

    p9.activeState = p10
    task.spawn(function() -- line: 88
        -- upvalues: p9 (copy)
        return p9:onStateEnter(p9.activeState)
    end)

    if p9.isFirstStateChange then
        p9.isFirstStateChange = false
    end
end

function t1.sendActionRequest(p11, p12, p13) -- line: 96
    -- upvalues: RunService (copy)
    if not RunService:IsServer() or not p11.actionRequestRemote then
        return nil
    end

    p11.actionRequestRemote:SendToAllPlayers(p12, p11.entityUUID, p13)
end

function t1.sendOutgoingStateUpdate(p14, p15) -- line: 105
    -- upvalues: RunService (copy)
    if not RunService:IsServer() or not p14.stateUpdatedRemote then
        return nil
    end

    p14.stateUpdatedRemote:SendToAllPlayers(p15, p14.entityUUID)
end

function t1.handleIncomingStateUpdates(p16) -- line: 114
    -- upvalues: default (copy)
    local connection = default.Client:WaitFor("EntityStateUpdate"):expect():Connect(function(p17, p18) -- line: 115
        -- upvalues: p16 (copy)
        if p18 == p16.entityUUID then
            p16:setEntityState(p17)
        end
    end)

    p16.deathMaid:GiveTask(connection)
end

function t1.handleIncomingActionRequests(p19) -- line: 123
    -- upvalues: default (copy)
    local connection = default.Client:WaitFor("EntityActionRequest"):expect():Connect(function(p20, p21, p22) -- line: 124
        -- upvalues: p19 (copy)
        if p21 == p19.entityUUID then
            p19:handleActionRequest(p20, p22)
        end
    end)

    p19.deathMaid:GiveTask(connection)
end

function t1.registerClientGameEntity(p23, p24) -- line: 132
    -- upvalues: StatefulEntityUtil (copy)
    p24:AddTag("ClientStatefulEntity")

    local entityUUID = p23.entityUUID

    if entityUUID ~= "" and entityUUID then
        local entityUUID2 = p23.entityUUID

        StatefulEntityUtil.uuidToClientEntity[entityUUID2] = p24
        p23.deathMaid:GiveTask(function() -- line: 140
            -- upvalues: entityUUID2 (copy), StatefulEntityUtil (copy)
            StatefulEntityUtil.uuidToClientEntity[entityUUID2] = nil
        end)
    end
end

return {
    StatefulEntity = t1
}
