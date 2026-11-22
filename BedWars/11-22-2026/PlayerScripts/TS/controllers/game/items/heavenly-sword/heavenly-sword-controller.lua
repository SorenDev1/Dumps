-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ProjectileHandler = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-handler").ProjectileHandler
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local LumenBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "lumen", "lumen-balance").LumenBalance
local OverpoweredGameBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "overpowered", "overpowered-game-balance").OverpoweredGameBalance
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "HeavenlySwordController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HeavenlySwordController"
    p1.animationMaid = Maid.new()
    p1.multiShotMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 53
    -- upvalues: KnitClient (copy), KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), QueueType (copy), LumenBalance (copy), OverpoweredGameBalance (copy), getItemMeta (copy), ItemType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.HEAVENLY_SWORD, {
        animations = {
            AnimationType.HEAVENLY_SWORD_CHARGE,
            AnimationType.HEAVENLY_SWORD_SWING
        },
        sounds = { GameSound.LIGHT_SWORD_CHARGE }
    })
    default.Client:Get("PlayerLightSwordSwing"):Connect(function(p3) -- line: 59
        -- upvalues: p2 (copy)
        p2:playEffect(p3.cFrame, p3.shooter)
    end)
    ClientSyncEvents.SwordChargedSwing:connect(function(p4) -- line: 62
        -- upvalues: p2 (copy), KnitClient (copy), KnitClient2 (copy), AnimationType (copy), QueueType (copy), LumenBalance (copy), OverpoweredGameBalance (copy), ItemType (copy)
        if p4.weapon.Name ~= ItemType.HEAVENLY_SWORD then
            return nil
        end

        local chargedAttack = p4.chargedAttack

        if chargedAttack ~= nil then
            chargedAttack = chargedAttack.chargeTime
        end

        local v3 = true

        if chargedAttack == 0 then
        elseif chargedAttack == chargedAttack and chargedAttack then
            if not p2.queueType then
                p2.queueType = KnitClient2.Controllers.MatchController:getQueueType()
            end

            v3 = false
        end

        if v3 then
            return nil
        end

        local v4 = if p2.queueType == QueueType.OVERPOWERED then OverpoweredGameBalance.SwordChargeTimeMultiplier else 1

        if p4.chargedAttack.chargeTime < LumenBalance.MIN_CHARGE_TIME * v4 then
            KnitClient2.Controllers.DefaultProjectileSourceController:clearProjectileHandler()

            return nil
        end

        local LumenUpgraded = p4.fromPlayer:GetAttribute("LumenUpgraded")

        if p4.chargedAttack.chargeTime < LumenBalance.MAX_CHARGE_TIME * v4 or LumenUpgraded == 0 or LumenUpgraded ~= LumenUpgraded or LumenUpgraded == "" or not LumenUpgraded then
            p2:fire(p4.fromPlayer, p4.weapon, p4.chargedAttack.chargeTime)

            return
        end

        p2:playAnimation(AnimationType.BEAR_CLAWS_FLURRY)
        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.BEAR_CLAWS_FLURRY)
        p2:fireMultiple(p4.fromPlayer, p4.weapon, p4.chargedAttack.chargeTime)
    end)

    local track, v5

    ClientSyncEvents.SwordCharge:connect(function(p5) -- line: 95
        -- upvalues: p2 (copy), track (ref), v5 (ref), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), getItemMeta (copy), ItemType (copy)
        if p5.itemType ~= ItemType.HEAVENLY_SWORD then
            return nil
        end

        task.spawn(function() -- line: 99
            -- upvalues: p5 (copy), p2 (copy), track (ref), v5 (ref), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), getItemMeta (copy)
            if p5.chargeState == ChargeState.Charging then
                Players.LocalPlayer:SetAttribute("IsCharging", true)

                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character:FindFirstChild("Humanoid")

                    if Character ~= nil then
                        Character = Character:FindFirstChild("Animator")
                    end
                end

                if not Character then
                    return nil
                end

                local v6 = getItemMeta(p5.itemType)
                local sword = v6.sword

                if sword ~= nil then
                    sword = sword.chargedAttack
                end

                if not sword then
                    return nil
                end

                p2:playAudio()

                local sword2 = v6.sword

                if sword2 ~= nil then
                    sword2 = sword2.chargedAttack.walkSpeedModifier

                    if sword2 ~= nil then
                        sword2 = sword2.delay
                    end
                end

                if sword2 == nil then
                    sword2 = 0
                end

                task.wait(sword2)

                local IsCharging = Players.LocalPlayer:GetAttribute("IsCharging")

                if IsCharging == 0 or IsCharging ~= IsCharging or IsCharging == "" or not IsCharging then
                    return nil
                end

                track = Character:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.HEAVENLY_SWORD_CHARGE))
                track:Play()
                track:AdjustSpeed(0.683)
                track:GetMarkerReachedSignal("end"):Connect(function() -- line: 144
                    -- upvalues: track (ref)
                    local track2 = track

                    if track2 ~= nil then
                        track2:AdjustSpeed(0)
                    end
                end)
                v5 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_HEAVENLY_SWORD_CHARGE)

                if v5 then
                    v5:GetMarkerReachedSignal("end"):Connect(function() -- line: 153
                        -- upvalues: v5 (ref)
                        local v7 = v5

                        if v7 ~= nil then
                            v7:AdjustSpeed(0)
                        end
                    end)
                end

                p2.animationMaid:GiveTask(function() -- line: 160
                    -- upvalues: track (ref), v5 (ref)
                    local track2 = track

                    if track2 ~= nil then
                        track2:Stop()
                    end

                    local track3 = track

                    if track3 ~= nil then
                        track3:Destroy()
                    end

                    local v8 = v5

                    if v8 ~= nil then
                        v8:Stop()
                    end

                    local v9 = v5

                    if v9 ~= nil then
                        v9:Destroy()
                    end
                end)
            elseif p5.chargeState == ChargeState.Charged then
            end

            if p5.chargeState ~= ChargeState.Idle then
                return
            end

            Players.LocalPlayer:SetAttribute("IsCharging", false)

            local track2 = track

            if track2 ~= nil then
                track2:Stop()
            end

            local track3 = track

            if track3 ~= nil then
                track3:Destroy()
            end

            local v10 = v5

            if v10 ~= nil then
                v10:Stop()
            end

            local v11 = v5

            if v11 ~= nil then
                v11:Destroy()
            end

            p2.animationMaid:DoCleaning()
        end)
    end)
end

function self.fire(p6, p7, p8, p9) -- line: 203
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), ProjectileHandler (copy), EntityUtil (copy), QueueType (copy), BedwarsKitSkinMeta (copy), LumenBalance (copy), OverpoweredGameBalance (copy), getItemMeta (copy), ItemType (copy), GameSound (copy)
    if not getItemMeta(ItemType.HEAVENLY_SWORD) then
        return nil
    end

    local v12 = KnitClient2.Controllers.DefaultProjectileSourceController:getProjectileHandler() or ProjectileHandler.new(1, 1, "sword_wave")

    KnitClient2.Controllers.DefaultProjectileSourceController:clearProjectileHandler()

    local LIGHT_SWORD_ATTACK = GameSound.LIGHT_SWORD_ATTACK
    local v13 = EntityUtil:getEntity(p7)

    if v13 ~= nil then
        v13 = v13:getInstance()
    end

    local HEAVENLY_SWORD, v14

    if v13 then
        local v16 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v13)]
        local heavenlySwordWave, v17

        if v16.lumen then
            v17 = v16.lumen.swordAttackSound
            heavenlySwordWave = v16.lumen.heavenlySwordWave
        else
            v17 = LIGHT_SWORD_ATTACK
        end

        local v18 = if p6.queueType == QueueType.OVERPOWERED then OverpoweredGameBalance.SwordChargeTimeMultiplier else 1

        v14 = v17

        if LumenBalance.MAX_CHARGE_TIME * v18 - (LumenBalance.MAX_CHARGE_TIME * v18 - LumenBalance.MIN_CHARGE_TIME * v18) / 2.5 <= p9 then
            HEAVENLY_SWORD = ItemType.HEAVENLY_SWORD

            if v16.lumen then
                HEAVENLY_SWORD = v16.lumen.heavenlySwordWave1
            end
        else
            HEAVENLY_SWORD = heavenlySwordWave
        end
    else
        v14 = LIGHT_SWORD_ATTACK
    end

    AudioManager:playAudio(v14, {
        category = AudioCategory.GAMEPLAY
    })
    p6:launchWave(HEAVENLY_SWORD, v12, p8, p6:getBeamVelocity())
end

function self.fireMultiple(p10, p11, p12, _) -- line: 243
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Workspace (copy), ProjectileHandler (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), getItemMeta (copy), ItemType (copy), GameSound (copy)
    local v19 = getItemMeta(ItemType.HEAVENLY_SWORD)
    local n1 = 0.3
    local v20
    local v21 = EntityUtil:getEntity(p11)

    if not v19 then
        return nil
    end

    local v22 = KnitClient2.Controllers.DefaultProjectileSourceController:getProjectileHandler()
    local v23 = v22

    if not v22 then
        v23 = ProjectileHandler.new(1, 1, "sword_wave")
    end

    local v24 = EntityUtil:getEntity(p11)

    if v24 ~= nil then
        v24 = v24:getInstance()
    end

    if v24 then
        local v26 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v24)]

        if v26.lumen then
            v20 = v26.lumen.heavenlySwordWave
        end
    end

    local v27 = Workspace:GetServerTimeNow() + 1.3

    p11:SetAttribute("IsCasting", v27)
    p10.multiShotMaid:GiveTask(function() -- line: 270
        -- upvalues: p11 (copy), v27 (copy)
        if p11:GetAttribute("IsCasting") == v27 then
            p11:SetAttribute("IsCasting", false)
        end
    end)

    local v28 = p10:getBeamVelocity()

    KnitClient2.Controllers.DefaultProjectileSourceController:clearProjectileHandler()
    RuntimeLib.Promise.defer(function() -- line: 279
        -- upvalues: p10 (copy), p11 (copy), p12 (copy), n1 (ref), v20 (ref), v21 (copy), v23 (ref), v28 (ref), AudioCategory (copy), AudioManager (copy), KnitClient (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), ItemType (copy), GameSound (copy)
        local n2 = 0
        local v29 = false

        while true do
            if v29 then
                n2 += 1
            else
                v29 = true
            end

            if n2 < 4 then
                local v30 = v21

                if v21 ~= nil then
                    v30 = v21:getItemInHand()

                    if v30 ~= nil then
                        v30 = v30.Name
                    end
                end

                if v30 ~= ItemType.HEAVENLY_SWORD then
                    break
                end

                if n2 == 3 then
                    n1 += 0.1
                    v20 = ItemType.HEAVENLY_SWORD

                    local v31 = EntityUtil:getEntity(p11)

                    if v31 ~= nil then
                        v31 = v31:getInstance()
                    end

                    if v31 then
                        local v33 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v31)]

                        if v33.lumen then
                            v20 = v33.lumen.heavenlySwordWave1
                        end
                    end
                end

                local LIGHT_SWORD_ATTACK = GameSound.LIGHT_SWORD_ATTACK
                local v34 = EntityUtil:getEntity(p11)

                if v34 ~= nil then
                    v34 = v34:getInstance()
                end

                if v34 then
                    local v36 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v34)]

                    if v36.lumen then
                        LIGHT_SWORD_ATTACK = v36.lumen.swordAttackSound
                    end
                end

                AudioManager:playAudio(LIGHT_SWORD_ATTACK, {
                    category = AudioCategory.GAMEPLAY
                })
                p10:launchWave(v20, v23, p12, v28)
                v28 = nil
                task.wait(n1)
                continue
            end

            p10.multiShotMaid:DoCleaning()

            return
        end

        p10.multiShotMaid:DoCleaning()

        return nil
    end)
end

function self.getBeamVelocity(_) -- line: 343
    -- upvalues: KnitClient2 (copy)
    return KnitClient2.Controllers.ProjectileController:getRecentBeamVelocity(0.25)
end

function self.launchWave(_, p16, p17, p18, p19) -- line: 346
    -- upvalues: KnitClient2 (copy), getItemSkinMeta (copy), getItemMeta (copy), ItemType (copy)
    local ProjectileController = KnitClient2.Controllers.ProjectileController
    local v40 = ProjectileController:calculateImportantLaunchValues(p17, false, nil)

    if not v40 then
        ProjectileController:disableTargeting()

        return nil
    end

    if p19 then
        v40.initialVelocity = p19
    end

    local projectileSource = getItemMeta(ItemType.HEAVENLY_SWORD).projectileSource
    local ItemSkin = p18:GetAttribute("ItemSkin")
    local v41 = projectileSource

    if ItemSkin then
        local v42 = getItemSkinMeta(ItemSkin)

        if v42 then
            v41 = {}

            for v43, v44 in projectileSource do
                v41[v43] = v44
            end

            local projectileSourceOverrides = v42.projectileSourceOverrides

            if type(projectileSourceOverrides) == "table" then
                for v45, v46 in projectileSourceOverrides do
                    v41[v45] = v46
                end
            end
        end
    end

    ProjectileController:launchProjectileWithValues(v40, p18, v41, p16)
end

function self.playAnimation(_, p21) -- line: 376
    -- upvalues: AnimationUtil (copy), Players (copy), GameAnimationUtil (copy)
    local v47 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(p21))

    if v47 ~= nil then
        v47:AdjustSpeed(1)
    end
end

function self.playAudio(p22) -- line: 383
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local LIGHT_SWORD_CHARGE = GameSound.LIGHT_SWORD_CHARGE
    local v48 = EntityUtil:getEntity(Players.LocalPlayer)

    if v48 ~= nil then
        v48 = v48:getInstance()
    end

    if v48 then
        local v50 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v48)]

        if v50.lumen then
            LIGHT_SWORD_CHARGE = v50.lumen.swordChargeSound
        end
    end

    local v51 = AudioManager:playAudio(LIGHT_SWORD_CHARGE, {
        category = AudioCategory.GAMEPLAY
    })

    if v51 then
        p22.animationMaid:GiveTask(function() -- line: 401
            -- upvalues: v51 (copy)
            v51:Stop()
        end)
    end
end

function self.playEffect(_, p24, p25) -- line: 406
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkinMeta (copy)
    if not p24 then
        return nil
    end

    local HeavenlySwordEffect = ReplicatedStorage.Assets.Effects.HeavenlySwordEffect
    local v53 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p25)]

    if v53.lumen then
        HeavenlySwordEffect = v53.lumen.heavenlySwordEffect
    end

    local clone = HeavenlySwordEffect:Clone()

    clone:PivotTo(p24)
    clone.Parent = Workspace
    clone:PivotTo(p24 * CFrame.new(0, 0, -6))
    task.delay(0.15, function() -- line: 423
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
