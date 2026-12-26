-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local OverpoweredGameBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "overpowered", "overpowered-game-balance").OverpoweredGameBalance
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "OverpoweredGameController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.OVERPOWERED })
    p1.Name = "OverpoweredGameController"
    p1.moveSpeedModifierMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 33
    -- upvalues: WatchCharacter (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), OverpoweredGameBalance (copy)
    WatchCharacter(function(p4, _) -- line: 35
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy), OverpoweredGameBalance (copy)
        if p4 == Players.LocalPlayer then
            task.delay(0.1, function() -- line: 37
                -- upvalues: p3 (copy), KnitClient (copy), OverpoweredGameBalance (copy)
                p3.moveSpeedModifierMaid:DoCleaning()

                local v3 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                    moveSpeedMultiplier = OverpoweredGameBalance.MoveSpeedMultiplier
                })

                p3.moveSpeedModifierMaid:GiveTask(v3)
            end)
        end
    end)
    ClientSyncEvents.AbilityCooldownModifierCheck:connect(function(p6) -- line: 48
        -- upvalues: OverpoweredGameBalance (copy)
        p6.cooldown *= OverpoweredGameBalance.AbilityCooldownMultiplier
    end)
    ClientSyncEvents.ProjectileCooldownModifierCheck:connect(function(p7) -- line: 51
        -- upvalues: OverpoweredGameBalance (copy)
        p7.cooldown *= OverpoweredGameBalance.ProjectileCooldownMultiplier
    end)
    ClientSyncEvents.ProjectileMaxChargeTimeModifierCheck:connect(function(p8) -- line: 54
        -- upvalues: OverpoweredGameBalance (copy)
        p8.maxChargeTime *= OverpoweredGameBalance.ProjectileMaxChargeTimeMultiplier
    end)
    ClientSyncEvents.CropGrowthTimeModifierCheck:connect(function(p9) -- line: 57
        -- upvalues: OverpoweredGameBalance (copy)
        p9.growthTime *= OverpoweredGameBalance.CropGrowthTimeMultiplier
    end)
    ClientSyncEvents.KitProgressModifierCheck:connect(function(p10) -- line: 60
        -- upvalues: OverpoweredGameBalance (copy)
        p10.amount *= OverpoweredGameBalance.KitProgressMultiplier
    end)
    ClientSyncEvents.ItemCooldownModifierCheck:connect(function(p11) -- line: 63
        -- upvalues: OverpoweredGameBalance (copy)
        p11.cooldown *= OverpoweredGameBalance.ItemCooldownMultiplier
    end)
    ClientSyncEvents.ResourceSpawnDelayModifierCheck:connect(function(p12) -- line: 66
        -- upvalues: OverpoweredGameBalance (copy)
        p12.spawnDelay *= OverpoweredGameBalance.ResourceSpawnDelayMultiplier
    end)
    ClientSyncEvents.RepeatingGiveItemModifierCheck:connect(function(p13) -- line: 69
        -- upvalues: OverpoweredGameBalance (copy)
        p13.interval *= OverpoweredGameBalance.RepeatingGiveItemIntervalMultiplier
    end)
    ClientSyncEvents.BuffDurationModifierCheck:connect(function(p14) -- line: 72
        -- upvalues: OverpoweredGameBalance (copy)
        p14.duration *= OverpoweredGameBalance.BuffDurationMultiplier
    end)
    ClientSyncEvents.DebuffDurationModifierCheck:connect(function(p15) -- line: 75
        -- upvalues: OverpoweredGameBalance (copy)
        p15.duration *= OverpoweredGameBalance.DebuffDurationMultiplier
    end)
    ClientSyncEvents.CastTimeModifierCheck:connect(function(p16) -- line: 78
        -- upvalues: OverpoweredGameBalance (copy)
        p16.castTime *= OverpoweredGameBalance.CastTimeMultiplier
    end)
    ClientSyncEvents.AbilityTickDelayModifierCheck:connect(function(p17) -- line: 81
        -- upvalues: OverpoweredGameBalance (copy)
        p17.tickDelay *= OverpoweredGameBalance.AbilityTickDelayMultiplier
    end)
    ClientSyncEvents.ConsumableConsumeTimeModifierCheck:connect(function(p18) -- line: 84
        -- upvalues: OverpoweredGameBalance (copy)
        p18.consumeTime *= OverpoweredGameBalance.ConsumableConsumeTimeMultiplier
    end)
    ClientSyncEvents.SwordChargeTimeModifierCheck:connect(function(p19) -- line: 87
        -- upvalues: OverpoweredGameBalance (copy)
        p19.maxChargeTime *= OverpoweredGameBalance.SwordChargeTimeMultiplier

        if p19.minChargeTime ~= nil then
            p19.minChargeTime *= OverpoweredGameBalance.SwordChargeTimeMultiplier
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
