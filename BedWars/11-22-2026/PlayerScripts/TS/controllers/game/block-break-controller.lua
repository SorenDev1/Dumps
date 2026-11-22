-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockBreaker = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "break", "block-breaker").BlockBreaker
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameCoreClientSyncEvents, preloadImages = out.DeviceUtil, out.GameCoreClientSyncEvents, out.preloadImages
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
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
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "BlockBreakController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: Flamework (copy), BlockBreaker (copy), Maid (copy), ClientBlockEngine (copy), HandKnitController (copy), DEFAULT_BREAK_COOLDOWN (copy), DEFAULT_BREAK_RANGE (copy)
    HandKnitController.constructor(p1)
    p1.Name = "BlockBreakController"
    p1.mobileLayoutController = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController")
    p1.maid = Maid.new()
    p1.blockBreaker = BlockBreaker.new(ClientBlockEngine)
    p1.cooldown = DEFAULT_BREAK_COOLDOWN
    p1.range = DEFAULT_BREAK_RANGE
end

function self.KnitStart(p2) -- line: 51
    -- upvalues: GameCoreClientSyncEvents (copy), preloadImages (copy), t (copy), ClientSyncEvents (copy), HandKnitController (copy), BedwarsImageId (copy), Setting (copy)
    HandKnitController.KnitStart(p2)
    preloadImages({
        BedwarsImageId.BLOCK_DAMAGED_1,
        BedwarsImageId.BLOCK_DAMAGED_2,
        BedwarsImageId.BLOCK_DAMAGED_3,
        BedwarsImageId.BLOCK_DAMAGED_4
    })
    ClientSyncEvents.SettingChanged:connect(function(p3) -- line: 54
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
    GameCoreClientSyncEvents.MobileLayoutRegistered:connect(function() -- line: 72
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
end

function self.isRelevantItem(_, p5) -- line: 85
    -- upvalues: getItemMeta (copy)
    return not not getItemMeta(p5.itemType).breakBlock
end

function self.onEnable(p6) -- line: 92
    -- upvalues: DeviceUtil (copy), KnitClient (copy), Players (copy), AnimationType (copy), DEFAULT_BREAK_COOLDOWN (copy), DEFAULT_BREAK_RANGE (copy), EnchantBalance (copy), EntityUtil (copy), getItemMeta (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    p6.blockBreaker:disable()
    p6.blockBreaker:enable()

    local v4 = p6:getHandItem()

    if v4 ~= nil then
        v4 = v4.itemType
    end

    local v5 = if v4 then getItemMeta(v4) else nil
    local v6 = if v5 == nil then v5 else v5.breakBlockCooldown
    local v7, v8

    if v6 == 0 then
        v8 = false
    elseif v6 == v6 and v6 then
        v7 = v6
        v8 = true
    else
        v8 = false
    end

    p6.cooldown = if not v8 then DEFAULT_BREAK_COOLDOWN else v7

    if v5 ~= nil then
        v5 = v5.breakBlockRange
    end

    local v9, v10

    if v5 == 0 then
        v10 = false
    elseif v5 == v5 and v5 then
        v9 = v5
        v10 = true
    else
        v10 = false
    end

    p6.range = if not v10 then DEFAULT_BREAK_RANGE else v9
    p6.blockBreaker:setCooldown(p6.cooldown)

    local v11 = EntityUtil:getEntity(Players.LocalPlayer)

    if v11 ~= nil then
        v11 = v11:getInstance()
    end

    if v11 and StatusEffectUtil:isActive(v11, StatusEffectType.TOOL_ENCHANT_EFFICIENCY) then
        p6.blockBreaker:setCooldown(p6.cooldown * (1 - EnchantBalance.EFFICIENCY_TOOL_PERCENT / 100))
    end

    p6.blockBreaker:setRange(p6.range)
    p6.maid:GiveTask(p6.blockBreaker.onBreak:Connect(function() -- line: 134
        -- upvalues: p6 (copy), KnitClient (copy), AnimationType (copy), getItemMeta (copy)
        local FP_USE_ITEM = AnimationType.FP_USE_ITEM
        local v12 = p6:getHandItem()

        if v12 ~= nil then
            v12 = v12.itemType
        end

        if v12 then
            local v13 = getItemMeta(v12)
            local breakBlockSwingAnimationOverride = v13.breakBlockSwingAnimationOverride

            if breakBlockSwingAnimationOverride ~= 0 and breakBlockSwingAnimationOverride == breakBlockSwingAnimationOverride and breakBlockSwingAnimationOverride then
                FP_USE_ITEM = v13.breakBlockSwingAnimationOverride
            end
        end

        KnitClient.Controllers.ViewmodelController:playAnimation(FP_USE_ITEM)
    end))

    if DeviceUtil.isMobileControls() and p6.blockBreaker.shouldDisplayMobileBtn and p6:isEnabled() then
        p6.blockBreaker:displayMobileBreakButton()
    end
end

function self.onDisable(p7) -- line: 154
    p7.blockBreaker:disable()
    p7.maid:DoCleaning()
    p7.blockBreaker:hideMobileBreakButton()
end

function self.getBlockBreaker(p8) -- line: 159
    return p8.blockBreaker
end

function self.setDefaultCooldown(p9) -- line: 162
    -- upvalues: DEFAULT_BREAK_COOLDOWN (copy), getItemMeta (copy)
    local v14 = p9:getHandItem()

    if v14 ~= nil then
        v14 = v14.itemType
    end

    local v15 = if v14 then getItemMeta(v14) else nil

    if v15 ~= nil then
        v15 = v15.breakBlockCooldown
    end

    local v16, v17

    if v15 == 0 then
        v17 = false
    elseif v15 == v15 and v15 then
        v16 = v15
        v17 = true
    else
        v17 = false
    end

    p9.cooldown = if not v17 then DEFAULT_BREAK_COOLDOWN else v16
    p9.blockBreaker:setCooldown(p9.cooldown)

    return p9.cooldown
end

function self.isBlockBreakEnabled(p10) -- line: 184
    return p10:isEnabled()
end

return {
    BlockBreakController = KnitClient.CreateController(self.new())
}
