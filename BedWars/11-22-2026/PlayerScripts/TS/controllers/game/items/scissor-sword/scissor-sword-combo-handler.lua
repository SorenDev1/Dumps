-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local ScissorSwordBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "scissor-sword-balance").ScissorSwordBalance
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "ScissorSwordComboHandler"
    end
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: Maid (copy)
    p1.comboCount = 0
    p1.lastComboTime = 0
    p1.eventMaid = Maid.new()
end

function self.enable(p2) -- line: 27
    -- upvalues: SyncEventPriority (copy), Players (copy), ClientSyncEvents (copy), EntityDamageEventZap (copy), ScissorSwordBalance (copy)
    local v3 = EntityDamageEventZap.On(function(_, _, _, _, p7, _, _, _, _, _, _, _, _, _) -- line: 28
        -- upvalues: p2 (copy), Players (copy), ScissorSwordBalance (copy)
        if p7 ~= Players.LocalPlayer.Character then
            return nil
        end

        local v4 = os.time()

        if p2.lastComboTime + ScissorSwordBalance.COMBO_TIME_WINDOW_SEC < v4 then
            p2.comboCount = 0
        else
            p2.comboCount += 1
        end

        p2.lastComboTime = v4
    end)

    p2.eventMaid:GiveTask(function() -- line: 42
        -- upvalues: v3 (copy)
        v3()
    end)
    p2.eventMaid:GiveTask(ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p17) -- line: 45
        -- upvalues: p2 (copy)
        if p17:isCancelled() or not p2:isScissorSword(p17.swordType) then
            return nil
        end

        p17.attackSpeed = p2:getAttackSpeedFromComboCount()
    end))
end

function self.disable(p18) -- line: 53
    p18.eventMaid:DoCleaning()
end

function self.isScissorSword(_, p20) -- line: 56
    -- upvalues: ItemType (copy)
    if p20 == ItemType.VILLAIN_SCISSOR_SWORD then
        return true
    end

    return p20 == ItemType.HERO_SCISSOR_SWORD
end

function self.getAttackSpeedFromComboCount(p21) -- line: 59
    -- upvalues: ScissorSwordBalance (copy)
    local v6 = 5 / (math.exp((p21.comboCount * -1 + 5) / 3) + 1)

    return ScissorSwordBalance.BASE_ATTACK_SPEED_SEC / v6
end

return {
    ScissorSwordComboHandler = self
}
