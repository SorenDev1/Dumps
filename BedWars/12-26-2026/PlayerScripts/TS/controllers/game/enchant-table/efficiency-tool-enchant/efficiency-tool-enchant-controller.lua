-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EnchantBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-util").EnchantBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local BlockBreakController = RuntimeLib.import(script, script.Parent.Parent.Parent, "block-break-controller").BlockBreakController
local t1 = {
    GameSound.EFFICIENCY_TOOL_ENCHANT_HIT_1,
    GameSound.EFFICIENCY_TOOL_ENCHANT_HIT_2,
    GameSound.EFFICIENCY_TOOL_ENCHANT_HIT_3,
    GameSound.EFFICIENCY_TOOL_ENCHANT_HIT_4
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "EfficiencyToolEnchantController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EfficiencyToolEnchantController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: AudioManager (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), EnchantBalance (copy), EntityUtil (copy), InventoryUtil (copy), getItemMeta (copy), StatusEffectType (copy), StatusEffectUtil (copy), BlockBreakController (copy), t1 (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 37
        -- upvalues: EnchantBalance (copy), StatusEffectType (copy), BlockBreakController (copy)
        if p3.statusEffect == StatusEffectType.TOOL_ENCHANT_EFFICIENCY then
            local v3 = BlockBreakController:getBlockBreaker()

            if v3 then
                v3:setCooldown(v3:getCooldown() * (1 - EnchantBalance.EFFICIENCY_TOOL_PERCENT / 100))
            end
        end
    end)
    ClientSyncEvents.DamageBlock:connect(function(p4) -- line: 46
        -- upvalues: AudioManager (copy), Players (copy), EntityUtil (copy), InventoryUtil (copy), getItemMeta (copy), StatusEffectType (copy), StatusEffectUtil (copy), t1 (copy)
        if p4:isCancelled() then
            return nil
        end

        local v4 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if not v4 then
            return
        end

        local v5 = getItemMeta(v4.itemType)
        local v6 = EntityUtil:getEntity(Players.LocalPlayer)

        if v6 ~= nil then
            v6 = v6:getInstance()
        end

        if v5.breakBlock and v6 and StatusEffectUtil:isActive(v6, StatusEffectType.TOOL_ENCHANT_EFFICIENCY) then
            AudioManager:playAudio(t1[math.random(0, #t1 - 1) + 1], {
                volumeMultiplier = 0.2
            })
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 67
        -- upvalues: StatusEffectType (copy), BlockBreakController (copy)
        if p5.statusEffect == StatusEffectType.TOOL_ENCHANT_EFFICIENCY and BlockBreakController:getBlockBreaker() then
            BlockBreakController:setDefaultCooldown()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
