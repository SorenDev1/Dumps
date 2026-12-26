-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local BlockBreaker = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "break", "block-breaker").BlockBreaker
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameCoreClientSyncEvents, preloadImages = out.DeviceUtil, out.GameCoreClientSyncEvents, out.preloadImages
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientBlockEngine = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-break-util")
local DEFAULT_BREAK_COOLDOWN, DEFAULT_BREAK_RANGE = v1.DEFAULT_BREAK_COOLDOWN, v1.DEFAULT_BREAK_RANGE
local EnchantBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-util").EnchantBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local YetiBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "yeti", "yeti-balance").YetiBalance
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "BlockBreakController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 45
    -- upvalues: Flamework (copy), BlockBreaker (copy), Maid (copy), ClientBlockEngine (copy), HandKnitController (copy), DEFAULT_BREAK_COOLDOWN (copy), DEFAULT_BREAK_RANGE (copy)
    HandKnitController.constructor(p1)
    p1.Name = "BlockBreakController"
    p1.mobileLayoutController = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController")
    p1.maid = Maid.new()
    p1.blockBreaker = BlockBreaker.new(ClientBlockEngine)
    p1.cooldown = DEFAULT_BREAK_COOLDOWN
    p1.normalReadyAfterBoostedSwing = 0
    p1.range = DEFAULT_BREAK_RANGE
end

function self.KnitStart(p2) -- line: 55
    -- upvalues: BlockEngineClientEvents (copy), GameCoreClientSyncEvents (copy), preloadImages (copy), SyncEventPriority (copy), Players (copy), t (copy), ClientSyncEvents (copy), HandKnitController (copy), YetiBalance (copy), BedwarsImageId (copy), Setting (copy), StatusEffectType (copy)
    HandKnitController.KnitStart(p2)
    preloadImages({
        BedwarsImageId.BLOCK_DAMAGED_1,
        BedwarsImageId.BLOCK_DAMAGED_2,
        BedwarsImageId.BLOCK_DAMAGED_3,
        BedwarsImageId.BLOCK_DAMAGED_4
    })
    ClientSyncEvents.SettingChanged:connect(function(p3) -- line: 58
        -- upvalues: p2 (copy), t (copy), Setting (copy)
        if p3.setting ~= Setting.MOBILE_BLOCK_BREAK_BUTTON or not t.boolean(p3.value) then
            return nil
        end

        p2.blockBreaker.shouldDisplayMobileBtn = p3.value

        if p2:isEnabled() then
            if p3.value then
                p2.blockBreaker:displayMobileBreakButton()
            else
                p2.blockBreaker:hideMobileBreakButton()
            end
        end
    end)
    GameCoreClientSyncEvents.MobileLayoutRegistered:connect(function() -- line: 76
        -- upvalues: p2 (copy)
        local BlockBreak = p2.mobileLayoutController:getLayoutDimensions("BlockBreak")

        if BlockBreak.position then
            p2.blockBreaker:setBlockBreakLayout(BlockBreak.position, BlockBreak.size)

            if p2.blockBreaker.shouldDisplayMobileBtn and p2:isEnabled() then
                p2.blockBreaker:hideMobileBreakButton()
                p2.blockBreaker:displayMobileBreakButton()
            end
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 88
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p4.statusEffect == StatusEffectType.YETI_ENRAGE and p4.entityInstance == Players.LocalPlayer.Character and p2:isEnabled() then
            p2.blockBreaker:setCooldown(p2:getNormalCooldown())
        end
    end)
    BlockEngineClientEvents.DamageBlock:setPriority(SyncEventPriority.MONITOR):connect(function(p5) -- line: 93
        -- upvalues: p2 (copy), YetiBalance (copy)
        local v4, v5

        if p5:isCancelled() then
            v5 = true
        elseif p2:isEnabled() then
            v4 = p2:isYetiEnraged() and YetiBalance.canMineFaster(p5.blockType)
            v5 = false
        else
            v5 = true
        end

        if v5 then
            return nil
        end

        local v6 = tick()
        local v7 = p2.normalReadyAfterBoostedSwing - v6

        if not v4 and v7 > 0 then
            p2.blockBreaker:setCooldown(v7)
            p5:setCancelled(true)

            return nil
        end

        if not v4 and p2.normalReadyAfterBoostedSwing == 0 then
            return nil
        end

        local v8 = p2:getNormalCooldown()

        p2.normalReadyAfterBoostedSwing = if v4 then v6 + v8 else 0

        local blockBreaker = p2.blockBreaker

        if v4 then
            v8 /= YetiBalance.ENRAGE_MINING_SPEED_MULTIPLIER
        end

        blockBreaker:setCooldown(v8)
    end)
end

function self.isYetiEnraged(_) -- line: 114
    -- upvalues: Players (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local v10 = EntityUtil:getEntity(Players.LocalPlayer)

    if v10 ~= nil then
        v10 = v10:getInstance()
    end

    return v10 ~= nil and (StatusEffectUtil:isActive(v10, StatusEffectType.YETI_ENRAGE))
end

function self.getNormalCooldown(p7) -- line: 122
    -- upvalues: Players (copy), EnchantBalance (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local v11 = EntityUtil:getEntity(Players.LocalPlayer)

    if v11 ~= nil then
        v11 = v11:getInstance()
    end

    if v11 and StatusEffectUtil:isActive(v11, StatusEffectType.TOOL_ENCHANT_EFFICIENCY) then
        return p7.cooldown * (1 - EnchantBalance.EFFICIENCY_TOOL_PERCENT / 100)
    end

    return p7.cooldown
end

function self.isRelevantItem(_, p9) -- line: 130
    -- upvalues: getItemMeta (copy)
    return not not getItemMeta(p9.itemType).breakBlock
end

function self.onEnable(p10) -- line: 137
    -- upvalues: DeviceUtil (copy), KnitClient (copy), AnimationType (copy), DEFAULT_BREAK_COOLDOWN (copy), DEFAULT_BREAK_RANGE (copy), getItemMeta (copy)
    p10.blockBreaker:disable()
    p10.blockBreaker:enable()

    local v12 = p10:getHandItem()

    if v12 ~= nil then
        v12 = v12.itemType
    end

    local v13 = if v12 then getItemMeta(v12) else nil
    local v14 = if v13 == nil then v13 else v13.breakBlockCooldown
    local v15, v16

    if v14 == 0 then
        v16 = false
    elseif v14 == v14 and v14 then
        v15 = v14
        v16 = true
    else
        v16 = false
    end

    p10.cooldown = if not v16 then DEFAULT_BREAK_COOLDOWN else v15

    if v13 ~= nil then
        v13 = v13.breakBlockRange
    end

    local v17, v18

    if v13 == 0 then
        v18 = false
    elseif v13 == v13 and v13 then
        v17 = v13
        v18 = true
    else
        v18 = false
    end

    p10.range = if not v18 then DEFAULT_BREAK_RANGE else v17
    p10.blockBreaker:setCooldown(p10:getNormalCooldown())
    p10.blockBreaker:setRange(p10.range)
    p10.maid:GiveTask(p10.blockBreaker.onBreak:Connect(function() -- line: 169
        -- upvalues: p10 (copy), KnitClient (copy), AnimationType (copy), getItemMeta (copy)
        local FP_USE_ITEM = AnimationType.FP_USE_ITEM
        local v19 = p10:getHandItem()

        if v19 ~= nil then
            v19 = v19.itemType
        end

        if v19 then
            local v20 = getItemMeta(v19)
            local breakBlockSwingAnimationOverride = v20.breakBlockSwingAnimationOverride

            if breakBlockSwingAnimationOverride ~= 0 and breakBlockSwingAnimationOverride == breakBlockSwingAnimationOverride and breakBlockSwingAnimationOverride then
                FP_USE_ITEM = v20.breakBlockSwingAnimationOverride
            end
        end

        KnitClient.Controllers.ViewmodelController:playAnimation(FP_USE_ITEM)
    end))

    if DeviceUtil.isMobileControls() and p10.blockBreaker.shouldDisplayMobileBtn and p10:isEnabled() then
        p10.blockBreaker:displayMobileBreakButton()
    end
end

function self.onDisable(p11) -- line: 189
    p11.blockBreaker:disable()
    p11.maid:DoCleaning()
    p11.blockBreaker:hideMobileBreakButton()
end

function self.getBlockBreaker(p12) -- line: 194
    return p12.blockBreaker
end

function self.setDefaultCooldown(p13) -- line: 197
    -- upvalues: DEFAULT_BREAK_COOLDOWN (copy), getItemMeta (copy)
    local v21 = p13:getHandItem()

    if v21 ~= nil then
        v21 = v21.itemType
    end

    local v22 = if v21 then getItemMeta(v21) else nil

    if v22 ~= nil then
        v22 = v22.breakBlockCooldown
    end

    local v23, v24

    if v22 == 0 then
        v24 = false
    elseif v22 == v22 and v22 then
        v23 = v22
        v24 = true
    else
        v24 = false
    end

    p13.cooldown = if not v24 then DEFAULT_BREAK_COOLDOWN else v23
    p13.blockBreaker:setCooldown(p13.cooldown)

    return p13.cooldown
end

function self.isBlockBreakEnabled(p14) -- line: 219
    return p14:isEnabled()
end

return {
    BlockBreakController = KnitClient.CreateController(self.new())
}
