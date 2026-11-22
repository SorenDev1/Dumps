-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ScissorSwordBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "scissor-sword-balance").ScissorSwordBalance
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ScissorSwordComboHandler = RuntimeLib.import(script, script.Parent, "scissor-sword-combo-handler").ScissorSwordComboHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "ScissorSwordController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: Maid (copy), HandKnitController (copy), AnimationType (copy), getItemMeta (copy), ItemType (copy), ScissorSwordComboHandler (copy)
    HandKnitController.constructor(p1)
    p1.Name = "ScissorSwordController"
    p1.scissorSwordMeta = {
        [ItemType.HERO_SCISSOR_SWORD] = getItemMeta(ItemType.HERO_SCISSOR_SWORD),
        [ItemType.VILLAIN_SCISSOR_SWORD] = getItemMeta(ItemType.VILLAIN_SCISSOR_SWORD)
    }
    p1.swordSwingAnimations = {
        AnimationType.SCISSOR_SWORD_SWING_1,
        AnimationType.SCISSOR_SWORD_SWING_2
    }
    p1.animationSequenceBufferSec = 0.5
    p1.connectionMaid = Maid.new()
    p1.lastSwingHadTarget = false
    p1.sequenceIndex = 0
    p1.comboHandler = ScissorSwordComboHandler.new()
end

function self.KnitStart(p2) -- line: 49
    -- upvalues: KnitClient (copy), HandKnitController (copy), AnimationType (copy), ItemType (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)

    local PreloadController = KnitClient.Controllers.PreloadController
    local HERO_SCISSOR_SWORD = ItemType.HERO_SCISSOR_SWORD
    local t4 = {
        sounds = {
            GameSound.SCISSOR_SWORD_SLASH_FAST_HERO,
            GameSound.SCISSOR_SWORD_SLASH_SLOW_HERO,
            GameSound.SCISSOR_SWORD_SLASH_FAST_VILLAIN,
            GameSound.SCISSOR_SWORD_SLASH_SLOW_VILLAIN
        }
    }
    local t5 = {}
    local v3 = #t5
    local swordSwingAnimations = p2.swordSwingAnimations
    local v4 = #swordSwingAnimations

    table.move(swordSwingAnimations, 1, v4, v3 + 1, t5)
    t5[v3 + v4 + 1] = AnimationType.FP_SWING_SWORD
    t4.animations = t5
    PreloadController:preloadForItemType(HERO_SCISSOR_SWORD, t4)

    local PreloadController2 = KnitClient.Controllers.PreloadController
    local VILLAIN_SCISSOR_SWORD = ItemType.VILLAIN_SCISSOR_SWORD
    local t6 = {
        sounds = {
            GameSound.SCISSOR_SWORD_SLASH_FAST_HERO,
            GameSound.SCISSOR_SWORD_SLASH_SLOW_HERO,
            GameSound.SCISSOR_SWORD_SLASH_FAST_VILLAIN,
            GameSound.SCISSOR_SWORD_SLASH_SLOW_VILLAIN
        }
    }
    local t7 = {}
    local v5 = #t7
    local swordSwingAnimations2 = p2.swordSwingAnimations
    local v6 = #swordSwingAnimations2

    table.move(swordSwingAnimations2, 1, v6, v5 + 1, t7)
    t7[v5 + v6 + 1] = AnimationType.FP_SWING_SWORD
    t6.animations = t7
    PreloadController2:preloadForItemType(VILLAIN_SCISSOR_SWORD, t6)
end

function self.isRelevantItem(p3, p4) -- line: 82
    return p3.scissorSwordMeta[p4.itemType] ~= nil
end

function self.onEnable(p5, p6, _) -- line: 87
    -- upvalues: Flamework (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), ScissorSwordBalance (copy), ChargeState (copy), CooldownId (copy), ItemType (copy), GameSound (copy)
    local _ = p5.scissorSwordMeta[p6.itemType]

    p5.comboHandler:enable()
    p5.connectionMaid:GiveTask(function() -- line: 92
        -- upvalues: p5 (copy)
        return p5.comboHandler:disable()
    end)
    p5.connectionMaid:GiveTask(ClientSyncEvents.SwordSwing:connect(function(p8) -- line: 95
        -- upvalues: p5 (copy), p6 (copy), AudioManager (copy)
        if p5.animationRunning and p5.lastSwingHadTarget then
            p8:setCancelled(true)
        end

        if p5.animationRunning then
            return nil
        end

        if p5.animationRunning then
            return
        end

        if p8.targetEntity then
            local activeAudioPlayback = p5.activeAudioPlayback

            if activeAudioPlayback ~= nil then
                activeAudioPlayback:Stop()
            end

            p5.activeAudioPlayback = AudioManager:playAudio(p5:getHitSound(p6.itemType, p8.attackSpeed))
        end

        p5.animationRunning = p5:playSwingAnimation(p8.swordType, p5.sequenceIndex)
        p5.sequenceIndex += 1
        p5.lastSwingHadTarget = not not p8.targetEntity

        if not p5.lastSwingHadTarget then
            p5.animationRunning = nil

            return nil
        end

        if p5.animationRunning then
            local v7 = p5.animationRunning.Length / p8.attackSpeed

            p5.animationRunning:AdjustSpeed(v7)
            p5.connectionMaid:GiveTask(p5.animationRunning.Stopped:Once(function() -- line: 124
                -- upvalues: p5 (copy)
                p5.animationRunning = nil
            end))
        end
    end))
    p5.connectionMaid:GiveTask(ClientSyncEvents.SwordCharge:connect(function(p9) -- line: 130
        -- upvalues: p5 (copy), Flamework (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), ScissorSwordBalance (copy), ChargeState (copy), CooldownId (copy), ItemType (copy), GameSound (copy)
        if p5.scissorSwordMeta[p9.itemType] == nil or p9.chargeState ~= ChargeState.Charged then
            return
        end

        if p9.chargeState == ChargeState.Charged then
            p5.animationRunning = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.SCISSOR_SWORD_COMBO_STRIKE))
            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.BEAR_CLAWS_FLURRY)

            if p5.animationRunning then
                p5.connectionMaid:GiveTask(p5.animationRunning.Stopped:Once(function() -- line: 142
                    -- upvalues: p5 (copy)
                    p5.animationRunning = nil
                end))
            end

            local v8 = if p9.itemType == ItemType.HERO_SCISSOR_SWORD then Color3.fromRGB(255, 224, 112) else Color3.fromRGB(88, 46, 158)

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.SCISSOR_SWORD_CHARGED_SWING, ScissorSwordBalance.COMBO_STRIKE_COOLDOWN_SEC, {
                cooldownBar = {
                    color = v8
                }
            })
        elseif p9.chargeState == ChargeState.Charging then
            local activeAudioPlayback = p5.activeAudioPlayback

            if activeAudioPlayback ~= nil then
                activeAudioPlayback:Stop()
            end

            p5.activeAudioPlayback = AudioManager:playAudio(GameSound.SCISSOR_SWORD_CHARGE_UP)
        end
    end))
end

function self.onDisable(p10) -- line: 162
    p10.connectionMaid:DoCleaning()
end

function self.getSwingAnimations(p11) -- line: 165
    -- upvalues: KnitClient (copy), AnimationType (copy)
    local t8 = {
        AnimationType.FP_SWING_SWORD
    }

    if KnitClient.Controllers.ViewmodelController:isVisible() then
        return t8
    end

    return p11.swordSwingAnimations
end

function self.getHitSound(_, p13, p14) -- line: 169
    -- upvalues: ItemType (copy), GameSound (copy)
    if p13 == ItemType.HERO_SCISSOR_SWORD then
        if p14 <= 0.4 then
            return GameSound.SCISSOR_SWORD_SLASH_FAST_HERO
        end

        return GameSound.SCISSOR_SWORD_SLASH_SLOW_HERO
    end

    if p14 <= 0.4 then
        return GameSound.SCISSOR_SWORD_SLASH_FAST_VILLAIN
    end

    return GameSound.SCISSOR_SWORD_SLASH_SLOW_VILLAIN
end

function self.playSwingAnimation(p15, _, p17) -- line: 176
    -- upvalues: KnitClient (copy), Players (copy), GameAnimationUtil (copy)
    local v9 = p15:getSwingAnimations()
    local v10 = v9[p17 % #v9 + 1]

    if KnitClient.Controllers.ViewmodelController:isVisible() then
        return (KnitClient.Controllers.ViewmodelController:playAnimation(v10))
    end

    return (GameAnimationUtil:playAnimation(Players.LocalPlayer, v10))
end

KnitClient.CreateController(self.new())

return nil
