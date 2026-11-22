-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local SpiderQueenBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "spider-queen-balance").SpiderQueenBalance
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "SpiderQueenWebbedController"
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
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SpiderQueenWebbedController"
    p1.slowMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: Players (copy), ClientSyncEvents (copy), KnitController (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 32
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p3.statusEffect ~= StatusEffectType.SPIDER_WEB_SLOW then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entityInstance)

        if not PlayerFromCharacter or PlayerFromCharacter ~= Players.LocalPlayer then
            return nil
        end

        p2:applySlow(PlayerFromCharacter, (StatusEffectUtil:getStacks(p3.entityInstance, p3.statusEffect)))
    end)
    ClientSyncEvents.StatusEffectChanged:connect(function(p4) -- line: 46
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p4.statusEffect ~= StatusEffectType.SPIDER_WEB_SLOW then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p4.entityInstance)

        if not PlayerFromCharacter or PlayerFromCharacter ~= Players.LocalPlayer then
            return nil
        end

        p2:applySlow(PlayerFromCharacter, (StatusEffectUtil:getStacks(p4.entityInstance, p4.statusEffect)))
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 60
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p5.statusEffect ~= StatusEffectType.SPIDER_WEB_SLOW then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5.entityInstance)

        if not PlayerFromCharacter or PlayerFromCharacter ~= Players.LocalPlayer then
            return nil
        end

        p2.slowMaid:DoCleaning()
    end)
end

function self.applySlow(p6, _, p8) -- line: 74
    -- upvalues: KnitClient (copy), Maid (copy), ClientSyncEvents (copy), SpiderQueenBalance (copy)
    p6.slowMaid:DoCleaning()

    local v5 = Maid.new()

    p6.slowMaid = v5

    local v6 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 1 - SpiderQueenBalance.SPIDER_WEB_SLOW_PER_STACK * p8
    })

    print("CLIENT Applying slow to player of ", 1 - SpiderQueenBalance.SPIDER_WEB_SLOW_PER_STACK * p8)
    v5:GiveTask(v6)

    local duration = ClientSyncEvents.DebuffDurationModifierCheck:fire(SpiderQueenBalance.SPIDER_WEB_SLOW_DURATION).duration

    task.delay(duration, function() -- line: 84
        -- upvalues: v5 (copy)
        v5:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
