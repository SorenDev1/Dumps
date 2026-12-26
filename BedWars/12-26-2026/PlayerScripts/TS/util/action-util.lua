-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players = services.ContextActionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent, "client-sync-events").ClientSyncEvents
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "ActionUtil"
    end
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 20
end

function self.disableActions(_, p3) -- line: 22
    -- upvalues: Maid (copy), ClientSyncEvents (copy)
    local v3 = Maid.new()

    if p3.disableSword then
        v3:GiveTask(ClientSyncEvents.BeforeSwordSwing:connect(function(p4) -- line: 25
            p4:setCancelled(true)
        end))
        v3:GiveTask(ClientSyncEvents.SwordCharge:connect(function(p5) -- line: 28
            p5:setCancelled(true)
        end))
    end

    if p3.disableAbilities then
        v3:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p6) -- line: 33
            -- upvalues: p3 (copy)
            local enabledAbilityOverrides = p3.enabledAbilityOverrides

            if enabledAbilityOverrides ~= nil then
                local ability = p6.ability

                enabledAbilityOverrides = table.find(enabledAbilityOverrides, ability) ~= nil
            end

            if enabledAbilityOverrides then
                return nil
            end

            p6:setCancelled(true)
        end))
        v3:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p7) -- line: 44
            -- upvalues: p3 (copy)
            local enabledAbilityOverrides = p3.enabledAbilityOverrides

            if enabledAbilityOverrides ~= nil then
                local ability = p7.ability

                enabledAbilityOverrides = table.find(enabledAbilityOverrides, ability) ~= nil
            end

            if enabledAbilityOverrides then
                return nil
            end

            p7:setCancelled(true)
        end))
    end

    if p3.disableBlockPlacement then
        v3:GiveTask(ClientSyncEvents.PlaceBlock:connect(function(p8) -- line: 57
            p8:setCancelled(true)
        end))
    end

    if p3.disableBlockBreaking then
        v3:GiveTask(ClientSyncEvents.DamageBlock:connect(function(p9) -- line: 62
            p9:setCancelled(true)
        end))
        v3:GiveTask(ClientSyncEvents.DamageBlockEffect:connect(function(p10) -- line: 65
            -- upvalues: p3 (copy)
            if p10.fromPlayer == p3.player then
                p10:setCancelled(true)
            end
        end))
    end

    if p3.disableAiming then
        v3:GiveTask(ClientSyncEvents.BeginProjectileTargeting:connect(function(p11) -- line: 72
            p11:setCancelled(true)
        end))
    end

    if p3.disableConsumingItems then
        v3:GiveTask(ClientSyncEvents.StartConsuming:connect(function(p12) -- line: 77
            p12:setCancelled(true)
        end))
    end

    return v3
end

function self.disableMovementInput(_) -- line: 83
    -- upvalues: ContextActionService (copy)
    local EnumItems = Enum.PlayerActions:GetEnumItems()

    local function v4(p14) -- line: 85
        -- upvalues: ContextActionService (copy)
        ContextActionService:BindAction("DisableMovement-" .. p14.Name, function() -- line: 86
            return Enum.ContextActionResult.Sink
        end, false, p14)
    end

    for v5, v6 in EnumItems do
        local _ = v5 - 1

        ContextActionService:BindAction("DisableMovement-" .. v6.Name, function() -- line: 86
            return Enum.ContextActionResult.Sink
        end, false, v6)
    end

    return function() -- line: 93
        -- upvalues: ContextActionService (copy)
        local EnumItems = Enum.PlayerActions:GetEnumItems()

        local function v7(p15) -- line: 95
            -- upvalues: ContextActionService (copy)
            ContextActionService:UnbindAction("DisableMovement-" .. p15.Name)
        end

        for v8, v9 in EnumItems do
            local _ = v8 - 1

            ContextActionService:UnbindAction("DisableMovement-" .. v9.Name)
        end
    end
end

function self.freezePlayer(_) -- line: 103
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if Character then
        Players.LocalPlayer.Character.PrimaryPart.Anchored = true
    end

    return function() -- line: 111
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if Character then
            Players.LocalPlayer.Character.PrimaryPart.Anchored = false
        end
    end
end

return {
    ActionUtil = self
}
