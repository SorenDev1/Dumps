-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BlackMarketeerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "black-marketeer-balance").BlackMarketeerBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "FuryPotionController"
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
    p1.Name = "FuryPotionController"
    p1.entityInstanceMaid = {}
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: SyncEventPriority (copy), ClientSyncEvents (copy), KnitController (copy), BlackMarketeerBalance (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGH):connect(function(p3) -- line: 32
        -- upvalues: BlackMarketeerBalance (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        local v3 = EntityUtil:getLocalPlayerEntity()

        if not v3 or not StatusEffectUtil:isActive(v3:getInstance(), StatusEffectType.FURY_POTION) then
            return nil
        end

        local v4 = 1 - (BlackMarketeerBalance.FURY_POTION_ATTACK_SPEED_MULTIPLIER - 1)

        p3.attackSpeed *= v4
        p3.config = {
            respectAttackSpeedOverride = true
        }
    end)
end

KnitClient.CreateController(self.new())

return nil
