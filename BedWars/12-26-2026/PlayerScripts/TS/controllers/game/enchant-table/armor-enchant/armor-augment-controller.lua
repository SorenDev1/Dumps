-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local AUGMENT_UPGRADE_EFFECT_DURATION = RuntimeLib.import(script, script.Parent, "armor-augment-manager-controller").AUGMENT_UPGRADE_EFFECT_DURATION
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "ArmorAugmentController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2, p3) -- line: 19
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ArmorAugmentController"
    p1.armorEnchant = p2
    p1.statusEffectType = p3
end

function self.KnitStart(p4) -- line: 25
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), default (copy), AUGMENT_UPGRADE_EFFECT_DURATION (copy)
    KnitController.KnitStart(p4)
    default.Client:Get("ArmorAugmentUpgraded"):Connect(function(p5) -- line: 27
        -- upvalues: p4 (copy), KnitClient (copy), AUGMENT_UPGRADE_EFFECT_DURATION (copy)
        if p5.armorEnchantName ~= p4.armorEnchant then
            return nil
        end

        p4:onArmorAugmentUpgraded(p5.player)
        task.delay(AUGMENT_UPGRADE_EFFECT_DURATION, function() -- line: 32
            -- upvalues: p5 (copy), KnitClient (copy)
            KnitClient.Controllers.ArmorAugmentManagerController:refreshArmorModels(p5.player)
        end)
    end)
    default.Client:Get("ArmorAugmentPassiveProced"):Connect(function(p6) -- line: 36
        -- upvalues: p4 (copy)
        if p6.armorEnchantName ~= p4.armorEnchant then
            return nil
        end

        p4:onArmorAugmentProced(p6.player, p6.procedBy)
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p7) -- line: 42
        -- upvalues: p4 (copy), EntityUtil (copy)
        if p7.statusEffect ~= p4.statusEffectType then
            return nil
        end

        local v2 = EntityUtil:getPlayerFromEntityInstance(p7.entityInstance)

        if not v2 then
            return nil
        end

        p4:onArmorEnchantRemoved(v2)
    end)
end

return {
    ArmorAugmentController = self
}
