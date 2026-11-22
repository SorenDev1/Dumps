-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AbilityState, AnimationUtil, ConstantManager = out.AudioCategory, out.AbilityState, out.AnimationUtil, out.ConstantManager
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local InOutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutQuad
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "void-knight-balance")
local getVoidKnightDefinitionForTier, VoidKnightBalance = v2.getVoidKnightDefinitionForTier, v2.VoidKnightBalance
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local VoidKnightNotification = RuntimeLib.import(script, script.Parent, "ui", "void-knight-notification").VoidKnightNotification
local VoidKnightSidebar = RuntimeLib.import(script, script.Parent, "ui", "void-knight-progression-ui").VoidKnightSidebar
local v3 = ConstantManager.registerConstants(script, {
    P1XRange = NumberRange.new(-30, 30),
    P1YRange = NumberRange.new(-15, 15),
    P1ZRange = NumberRange.new(0, 0)
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 50
        return "VoidKnightController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 56
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 60
    -- upvalues: VoidKnightBalance (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.VOID_KNIGHT)
    p1.Name = "VoidKnightController"
    p1.random = Random.new()
    p1.currentProgress = 0
    p1.currentKills = 0
    p1.currentTier = VoidKnightBalance.ProgressTiers.BASE
end

function self.KnitStart(p2) -- line: 68
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 71
    -- upvalues: Flamework (copy), AudioCategory (copy), AbilityState (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ClientStore (copy), AbilityId (copy), AbilityMeta (copy), getVoidKnightDefinitionForTier (copy), VoidKnightBalance (copy), BedwarsKitSkinMeta (copy), InventoryUtil (copy), ItemType (copy), GameSound (copy)
    p3:mountSidebarUI(p4)
    p4:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(VoidKnightBalance.HaltedProgressAttribute):Connect(function() -- line: 73
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), Players (copy), getVoidKnightDefinitionForTier (copy), VoidKnightBalance (copy), InventoryUtil (copy), ItemType (copy)
        local Attribute = Players.LocalPlayer:GetAttribute(VoidKnightBalance.HaltedProgressAttribute)

        if not p3.enabledConsumeAbility then
            return nil
        end

        if Attribute then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledConsumeAbility, AbilityState.DISABLED)
        else
            local progressionRequirements = getVoidKnightDefinitionForTier((Players.LocalPlayer:GetAttribute(VoidKnightBalance.TierAttribute))).progressionRequirements

            if progressionRequirements ~= nil then
                progressionRequirements = progressionRequirements.resourceType
            end

            if progressionRequirements == ItemType.IRON and InventoryUtil.getAmount(Players.LocalPlayer, ItemType.IRON) >= VoidKnightBalance.IronPerConsume or progressionRequirements == ItemType.EMERALD and InventoryUtil.getAmount(Players.LocalPlayer, ItemType.EMERALD) >= VoidKnightBalance.EmeraldPerConsume then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledConsumeAbility, AbilityState.READY)
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledConsumeAbility, AbilityState.DISABLED)
            end
        end
    end))
    p4:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(VoidKnightBalance.TierAttribute):Connect(function() -- line: 95
        -- upvalues: p3 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), getVoidKnightDefinitionForTier (copy), VoidKnightBalance (copy), BedwarsKitSkinMeta (copy), ItemType (copy), GameSound (copy)
        local Attribute = Players.LocalPlayer:GetAttribute(VoidKnightBalance.TierAttribute)

        if not Players.LocalPlayer.Character then
            return nil
        end

        local void_knight = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Players.LocalPlayer.Character)].void_knight

        AudioManager:playAudio((if void_knight then void_knight.levelUpSounds else {
            GameSound.VOID_KNIGHT_LEVEL_UP_1,
            GameSound.VOID_KNIGHT_LEVEL_UP_2,
            GameSound.VOID_KNIGHT_LEVEL_UP_3,
            GameSound.VOID_KNIGHT_LEVEL_UP_4
        })[Attribute - 1 + 1], {
            position = nil,
            volumeMultiplier = 1.2,
            category = AudioCategory.EFFECTS
        })
        p3:sendTierNotifications(getVoidKnightDefinitionForTier(Attribute), Attribute)

        local progressionRequirements = getVoidKnightDefinitionForTier(Attribute).progressionRequirements

        if progressionRequirements and progressionRequirements.resourceType == ItemType.EMERALD then
            local consumeIronRef = p3.consumeIronRef

            if consumeIronRef ~= nil then
                consumeIronRef.Destroy()
            end

            if Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbilities()[AbilityId.VOID_KNIGHT_CONSUME_EMERALD] ~= nil then
                return nil
            end

            local v8 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
            local VOID_KNIGHT_CONSUME_EMERALD = AbilityId.VOID_KNIGHT_CONSUME_EMERALD
            local t4 = {}

            for v9, v10 in AbilityMeta[AbilityId.VOID_KNIGHT_CONSUME_EMERALD].triggerConfig do
                t4[v9] = v10
            end

            v8:enableAbility(VOID_KNIGHT_CONSUME_EMERALD, t4):andThen(function(p5) -- line: 129
                -- upvalues: p3 (copy)
                p3.consumeEmeraldRef = p5
            end)
            p3.enabledConsumeAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.VOID_KNIGHT_CONSUME_EMERALD)
        end

        if getVoidKnightDefinitionForTier(p3.currentTier).unlocksAscendancy then
            local consumeIronRef = p3.consumeIronRef

            if consumeIronRef ~= nil then
                consumeIronRef.Destroy()
            end

            local consumeEmeraldRef = p3.consumeEmeraldRef

            if consumeEmeraldRef ~= nil then
                consumeEmeraldRef.Destroy()
            end

            local v11 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
            local VOID_KNIGHT_ASCEND = AbilityId.VOID_KNIGHT_ASCEND
            local t5 = {}

            for v12, v13 in AbilityMeta[AbilityId.VOID_KNIGHT_ASCEND].triggerConfig do
                t5[v12] = v13
            end

            v11:enableAbility(VOID_KNIGHT_ASCEND, t5)
        end
    end))

    local v14 = ClientStore.changed:connect(function(p6, p7) -- line: 155
        -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), AbilityId (copy), VoidKnightBalance (copy), InventoryUtil (copy), ItemType (copy)
        if Players.LocalPlayer:GetAttribute(VoidKnightBalance.HaltedProgressAttribute) == true then
            return nil
        end

        local items = p7.Inventory.observedInventory.inventory.items

        local function v15(p8) -- line: 162
            -- upvalues: ItemType (copy)
            return p8.itemType == ItemType.IRON
        end

        local v16

        for v17, v18 in items do
            local _ = v17 - 1

            if v18.itemType == ItemType.IRON == true then
                v16 = v18
                break
            end

            v16 = nil
        end

        local items2 = p6.Inventory.observedInventory.inventory.items

        local function v19(p9) -- line: 176
            -- upvalues: ItemType (copy)
            return p9.itemType == ItemType.IRON
        end

        local v20

        for v21, v22 in items2 do
            local _ = v21 - 1

            if v22.itemType == ItemType.IRON == true then
                v20 = v22
                break
            end

            v20 = nil
        end

        if v16 == v20 then
            return nil
        end

        local v23 = InventoryUtil.getAmount(Players.LocalPlayer, ItemType.IRON)
        local v24 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.VOID_KNIGHT_CONSUME_IRON)

        if not v24 then
            return nil
        end

        if VoidKnightBalance.IronPerConsume <= v23 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v24, AbilityState.READY)
        else
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v24, AbilityState.DISABLED)
        end
    end)

    p4:GiveTask(function() -- line: 203
        -- upvalues: v14 (copy)
        v14:disconnect()
    end)

    local v25 = ClientStore.changed:connect(function(p10, p11) -- line: 207
        -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), AbilityId (copy), VoidKnightBalance (copy), InventoryUtil (copy), ItemType (copy)
        if Players.LocalPlayer:GetAttribute(VoidKnightBalance.HaltedProgressAttribute) == true then
            return nil
        end

        local items = p11.Inventory.observedInventory.inventory.items

        local function v26(p12) -- line: 214
            -- upvalues: ItemType (copy)
            return p12.itemType == ItemType.EMERALD
        end

        local v27

        for v28, v29 in items do
            local _ = v28 - 1

            if v29.itemType == ItemType.EMERALD == true then
                v27 = v29
                break
            end

            v27 = nil
        end

        local items2 = p10.Inventory.observedInventory.inventory.items

        local function v30(p13) -- line: 228
            -- upvalues: ItemType (copy)
            return p13.itemType == ItemType.EMERALD
        end

        local v31

        for v32, v33 in items2 do
            local _ = v32 - 1

            if v33.itemType == ItemType.EMERALD == true then
                v31 = v33
                break
            end

            v31 = nil
        end

        if v27 == v31 then
            return nil
        end

        local v34 = InventoryUtil.getAmount(Players.LocalPlayer, ItemType.EMERALD)
        local v35 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.VOID_KNIGHT_CONSUME_EMERALD)

        if not v35 then
            return nil
        end

        if VoidKnightBalance.EmeraldPerConsume <= v34 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v35, AbilityState.READY)
        else
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v35, AbilityState.DISABLED)
        end
    end)

    p4:GiveTask(function() -- line: 255
        -- upvalues: v25 (copy)
        return v25:disconnect()
    end)
end

function self.onAbilityUsed(p14, p15, p16) -- line: 259
    -- upvalues: Players (copy), AbilityId (copy)
    if p16:isCancelled() then
        return nil
    end

    if p15 == Players.LocalPlayer.Character then
        local ability = p16.ability

        if ability == AbilityId.VOID_KNIGHT_CONSUME_IRON then
            p14:onConsumeIron(p15, p16)
        elseif ability == AbilityId.VOID_KNIGHT_CONSUME_EMERALD then
            p14:onConsumeEmerald(p15, p16)
        elseif ability == AbilityId.VOID_KNIGHT_ASCEND then
            p14:onAscend(p15, true)
        end

        return
    end

    p14:onAbilityUsedByNonLocalPlayer(p15, p16.ability)

    return nil
end

function self.onKitLocalDeactivated(_) -- line: 283
end

function self.onKitReplicationActivated(_, _) -- line: 285
end

function self.onKitReplicationDeactivated(_) -- line: 287
end

function self.onInnateAbilityEnabled(p21, _, p23) -- line: 289
    -- upvalues: Flamework (copy), AbilityId (copy)
    p21.consumeIronRef = p23
    p21.enabledConsumeAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.VOID_KNIGHT_CONSUME_IRON)
end

function self.onAbilityUsedByNonLocalPlayer(p24, p25, p26) -- line: 293
    -- upvalues: AnimationUtil (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p26 ~= AbilityId.VOID_KNIGHT_CONSUME_IRON and p26 ~= AbilityId.VOID_KNIGHT_CONSUME_EMERALD then
        if p26 == AbilityId.VOID_KNIGHT_ASCEND then
            p24:onAscend(p25, false)
        end
    else
        AnimationUtil:playAnimation(p25, GameAnimationUtil:getAssetId(AnimationType.USE_GRAVESTONE), {
            looped = false
        })
    end
end

function self.enableAscensionParticles(_, p28, p29) -- line: 311
    -- upvalues: default (copy), Players (copy), Workspace (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p28)
    local v36 = p28:WaitForChild("UpperTorso", 5)

    if not v36 then
        if not ((not PlayerFromCharacter or PlayerFromCharacter.Character == p28) and p28:IsDescendantOf(Workspace)) then
            return nil
        end

        default.Warn("Timed out waiting for " .. p28:GetFullName() .. ".UpperTorso")

        return nil
    end

    local v37 = v36:WaitForChild("AscensionEffect", 3)

    if not v37 then
        return
    end

    local Descendants = v37:GetDescendants()

    local function v38(p30) -- line: 324
        if p30:IsA("ParticleEmitter") then
            return p30
        end
    end

    local t6 = {}
    local n1 = 0

    for v39, v40 in Descendants do
        local _ = v39 - 1
        local v41 = if v40:IsA("ParticleEmitter") then v40 else nil

        if v41 ~= nil then
            n1 += 1
            t6[n1] = v41
        end
    end

    for v42, v43 in t6 do
        local _ = v42 - 1

        v43.Enabled = p29
    end
end

function self.onAscend(_, p32, p33) -- line: 349
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local void_knight = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(p32)].void_knight

    AudioManager:playAudio(if void_knight then void_knight.ascendSound else GameSound.VOID_KNIGHT_ASCEND, {
        volumeMultiplier = 1.3,
        position = if p33 then nil else p32:GetPivot().Position,
        category = AudioCategory.EFFECTS
    })
end

function self.onConsumeIron(p34, p35, p36) -- line: 359
    -- upvalues: default (copy), Players (copy), ReplicatedStorage (copy), VoidKnightBalance (copy), InventoryUtil (copy), ItemType (copy), ItemUtil (copy)
    if InventoryUtil.getAmount(Players.LocalPlayer, ItemType.IRON) < VoidKnightBalance.IronPerConsume or Players.LocalPlayer:GetAttribute(VoidKnightBalance.HaltedProgressAttribute) == true then
        p36:setCancelled(true)

        return nil
    end

    p34:playConsumeEffectsOnCharacter(p35)

    local Position = p36.userCharacter:GetPivot().Position

    task.spawn(function() -- line: 371
        -- upvalues: p34 (copy), p36 (copy), Position (copy), default (copy), ReplicatedStorage (copy), VoidKnightBalance (copy), ItemType (copy), ItemUtil (copy)
        local n2 = 0
        local v46 = false

        while true do
            if v46 then
                n2 += 1
            else
                v46 = true
            end

            if not (n2 < VoidKnightBalance.IronPerConsume) then
                break
            end

            local v47 = ReplicatedStorage:WaitForChild("Items", 10)

            if v47 then
                local v48 = v47:WaitForChild(ItemType.IRON, 10)

                if v48 then
                    local v49 = ItemUtil.cloneItemIntoModel(v48)

                    task.spawn(function() -- line: 396
                        -- upvalues: v49 (copy), p34 (copy), p36 (copy), Position (copy)
                        p34:playItemConsumeEffect(v49, Position, function() -- line: 397
                            -- upvalues: p36 (copy)
                            return p36.userCharacter:GetPivot()
                        end, 1)
                    end)
                else
                    default.Warn("Timed out waiting for " .. v47:GetFullName() .. "." .. ItemType.IRON)
                end
            else
                default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Items")
            end
        end
    end)
end

function self.playConsumeEffectsOnCharacter(_, p38) -- line: 405
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient2 (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local void_knight = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(p38)].void_knight

    AnimationUtil:playAnimation(p38, GameAnimationUtil:getAssetId(AnimationType.USE_GRAVESTONE), {
        looped = false
    })
    AudioManager:playAudio(if void_knight then void_knight.consumeSound else GameSound.VOID_KNIGHT_CONSUME, {
        position = nil,
        category = AudioCategory.EFFECTS
    })
end

function self.onConsumeEmerald(p39, p40, p41) -- line: 416
    -- upvalues: default (copy), Players (copy), ReplicatedStorage (copy), VoidKnightBalance (copy), InventoryUtil (copy), ItemType (copy), ItemUtil (copy)
    if InventoryUtil.getAmount(Players.LocalPlayer, ItemType.EMERALD) < VoidKnightBalance.EmeraldPerConsume or Players.LocalPlayer:GetAttribute(VoidKnightBalance.HaltedProgressAttribute) == true then
        p41:setCancelled(true)

        return nil
    end

    p39:playConsumeEffectsOnCharacter(p40)

    local Position = p41.userCharacter:GetPivot().Position

    task.spawn(function() -- line: 428
        -- upvalues: p39 (copy), p41 (copy), Position (copy), default (copy), ReplicatedStorage (copy), VoidKnightBalance (copy), ItemType (copy), ItemUtil (copy)
        local n3 = 0
        local v52 = false

        while true do
            if v52 then
                n3 += 1
            else
                v52 = true
            end

            if not (n3 < VoidKnightBalance.EmeraldPerConsume) then
                break
            end

            local v53 = ReplicatedStorage:WaitForChild("Items", 10)

            if v53 then
                local v54 = v53:WaitForChild(ItemType.EMERALD, 10)

                if v54 then
                    local v55 = ItemUtil.cloneItemIntoModel(v54)

                    task.spawn(function() -- line: 453
                        -- upvalues: v55 (copy), p39 (copy), p41 (copy), Position (copy)
                        p39:playItemConsumeEffect(v55, Position, function() -- line: 454
                            -- upvalues: p41 (copy)
                            return p41.userCharacter:GetPivot()
                        end, 1)
                    end)
                else
                    default.Warn("Timed out waiting for " .. v53:GetFullName() .. "." .. ItemType.EMERALD)
                end
            else
                default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Items")
            end
        end
    end)
end

function self.sendTierNotifications(_, p43, p44) -- line: 462
    -- upvalues: Flamework (copy), v1 (copy), src2 (copy), VoidKnightBalance (copy), VoidKnightNotification (copy)
    for _, v56 in v1.entries(p43) do
        local v57 = v56[1]

        if v56[2] ~= false then
            local v58 = Color3.fromRGB(181, 89, 237)
            local v59 = Color3.fromRGB(140, 23, 237)

            if p44 == VoidKnightBalance.ProgressTiers.CHOSEN then
                v58 = Color3.fromRGB(240, 148, 82)
                v59 = Color3.fromRGB(237, 143, 23)
            end

            local v60

            if v57 == "armorValues" then
                v60 = "- Increased Armor Strength"
            elseif v57 == "swordItem" then
                if p44 ~= VoidKnightBalance.ProgressTiers.CHOSEN then
                    v60 = "- Increased Sword Damage"
                end
            elseif v57 == "unlocksDecay" then
                if p44 == VoidKnightBalance.ProgressTiers.EMPOWERED then
                    v60 = "- Unlocked Void Decay"
                end
            elseif v57 == "unlocksShield" then
                if p44 == VoidKnightBalance.ProgressTiers.CORRUPTED then
                    v60 = "- Unlocked Void Shield"
                end
            elseif v57 == "unlocksAscendancy" and p44 == VoidKnightBalance.ProgressTiers.CHOSEN then
                v60 = "- Unlocked Void Ascendance"
            end

            if v60 ~= "" and v60 then
                local v61 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(VoidKnightNotification, {
                    fadeTime = 1.25,
                    duration = 3,
                    text = v60,
                    textColor3 = v58,
                    textStrokeColor3 = v59
                }))

                task.delay(6, function() -- line: 519
                    -- upvalues: v61 (copy)
                    v61:DoCleaning()
                end)
                task.wait(0.5)
            end
        end
    end
end

self.playItemConsumeEffect = RuntimeLib.async(function(p45, p46, p47, p48, p49, p50) -- line: 526
    -- upvalues: GameQueryUtil (copy), InOutQuad (copy), TweenService (copy), Workspace (copy), default2 (copy), v3 (copy)
    local v63 = p46
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v64, v65

    if p50 == 0 then
        v65 = false
    elseif p50 == p50 and p50 then
        v64 = p50
        v65 = true
    else
        v65 = false
    end

    if not v65 then
        v64 = ServerTimeNow
    end

    local v66 = ServerTimeNow - v64
    local v67 = p48()

    if not v67 then
        return false
    end

    local Position = (v67 * CFrame.new(p45.random:NextNumber(v3.P1XRange.Min, v3.P1XRange.Max), p45.random:NextNumber(v3.P1YRange.Min, v3.P1YRange.Max), p45.random:NextNumber(v3.P1ZRange.Min, v3.P1ZRange.Max))):Lerp(v67, 0.5).Position

    v63 = p46:Clone()
    task.delay(0.2, function() -- line: 539
        -- upvalues: v63 (ref), TweenService (copy)
        local Descendants = v63:GetDescendants()

        local function v68(p51) -- line: 541
            return p51:IsA("BasePart")
        end

        local t8 = {}
        local n4 = 0

        for v69, v70 in Descendants do
            local _ = v69 - 1

            if v70:IsA("BasePart") == true then
                n4 += 1
                t8[n4] = v70
            end
        end

        local function v71(p52) -- line: 555
            -- upvalues: TweenService (copy)
            TweenService:Create(p52, TweenInfo.new(0.5), {
                Color = Color3.fromRGB(0, 0, 0)
            }):Play()
        end

        for v72, v73 in t8 do
            v71(v73, v72 - 1, t8)
        end
    end)

    local Descendants = v63:GetDescendants()

    local function v74(p53) -- line: 565
        -- upvalues: GameQueryUtil (copy)
        return GameQueryUtil:setQueryIgnored(p53, true)
    end

    for v75, v76 in Descendants do
        local _ = v75 - 1

        GameQueryUtil:setQueryIgnored(v76, true)
    end

    v63.Parent = Workspace
    default2(p49 - v66, InOutQuad, function(p54) -- line: 572
        -- upvalues: v63 (ref), p47 (copy), p48 (copy), Position (copy)
        local v78 = p48()

        if v78 ~= nil then
            v78 = v78.Position
        end

        if not v78 then
            return nil
        end

        local v79 = p47:Lerp(Position, p54):Lerp(Position:Lerp(v78, p54), p54)
        local v80 = v63

        v80:PivotTo(CFrame.new(v79) * CFrame.Angles(0, 6.283185307179586 * p54, 0))
    end, v66, 1):Wait()
    v63:Destroy()

    return true
end)

function self.mountSidebarUI(p55, p56) -- line: 593
    -- upvalues: src2 (copy), default (copy), Players (copy), VoidKnightBalance (copy), VoidKnightSidebar (copy)
    local Attribute = Players.LocalPlayer:GetAttribute(VoidKnightBalance.ProgressAttribute)

    p55.currentProgress = if Attribute == nil then 0 else Attribute

    local Attribute2 = Players.LocalPlayer:GetAttribute(VoidKnightBalance.KillsAttribute)

    p55.currentKills = if Attribute2 == nil then 0 else Attribute2

    local Attribute3 = Players.LocalPlayer:GetAttribute(VoidKnightBalance.TierAttribute)

    p55.currentTier = if Attribute3 == nil then 0 else Attribute3

    local v81 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v81 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local v82 = src2.mount(src2.createElement(VoidKnightSidebar, {
        progress = p55.currentProgress,
        kills = p55.currentKills,
        tier = p55.currentTier
    }), v81)

    p56:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(VoidKnightBalance.ProgressAttribute):Connect(function() -- line: 619
        -- upvalues: p55 (copy), v82 (copy), src2 (copy), Players (copy), VoidKnightBalance (copy), VoidKnightSidebar (copy)
        p55.currentProgress = Players.LocalPlayer:GetAttribute(VoidKnightBalance.ProgressAttribute)
        src2.update(v82, src2.createElement(VoidKnightSidebar, {
            progress = p55.currentProgress,
            kills = p55.currentKills,
            tier = p55.currentTier
        }))
    end))
    p56:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(VoidKnightBalance.KillsAttribute):Connect(function() -- line: 628
        -- upvalues: p55 (copy), v82 (copy), src2 (copy), Players (copy), VoidKnightBalance (copy), VoidKnightSidebar (copy)
        p55.currentKills = Players.LocalPlayer:GetAttribute(VoidKnightBalance.KillsAttribute)
        src2.update(v82, src2.createElement(VoidKnightSidebar, {
            progress = p55.currentProgress,
            kills = p55.currentKills,
            tier = p55.currentTier
        }))
    end))
    p56:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(VoidKnightBalance.TierAttribute):Connect(function() -- line: 637
        -- upvalues: p55 (copy), v82 (copy), src2 (copy), Players (copy), VoidKnightBalance (copy), VoidKnightSidebar (copy)
        p55.currentTier = Players.LocalPlayer:GetAttribute(VoidKnightBalance.TierAttribute)
        src2.update(v82, src2.createElement(VoidKnightSidebar, {
            progress = p55.currentProgress,
            kills = p55.currentKills,
            tier = p55.currentTier
        }))
    end))
    p56:GiveTask(function() -- line: 646
        -- upvalues: v82 (copy), src2 (copy)
        src2.unmount(v82)
    end)
end

KnitClient.CreateController(self.new())

return nil
