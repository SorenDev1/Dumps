-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InOutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutExpo
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "HellSaberController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "HellSaberController"
    p1.animationMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: RuntimeLib (copy), KnitClient (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), EntityUtil (copy), getItemMeta (copy), ItemType (copy), default2 (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.INFERNAL_SABER, {
        animations = { AnimationType.INFERNO_SWORD_CHARGE },
        sounds = { GameSound.INFERNAL_SWORD_CHARGE }
    })
    default2.Client:Get("HellBladeSpinEffect"):Connect(function(p3) -- line: 54
        -- upvalues: p2 (copy)
        p2:playEffects(p3.player)
    end)
    ClientSyncEvents.SwordChargedSwing:connect(function(p4) -- line: 57
        -- upvalues: RuntimeLib (copy), KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy), EntityUtil (copy), ItemType (copy), default2 (copy)
        if p4.weapon.Name ~= ItemType.INFERNAL_SABER then
            return nil
        end

        if not (p4.chargedAttack.chargeTime >= 0.5) then
            return
        end

        local v3 = Workspace:GetServerTimeNow() + 0.25

        Players.LocalPlayer:SetAttribute("IsCasting", v3)
        task.delay(0.25, function() -- line: 64
            -- upvalues: v3 (copy), Players (copy)
            if Players.LocalPlayer:GetAttribute("IsCasting") == v3 then
                return Players.LocalPlayer:SetAttribute("IsCasting", false)
            end
        end)
        default2.Client:Get("HellBladeRelease"):SendToServer({
            chargeTime = p4.chargedAttack.chargeTime,
            player = p4.fromPlayer,
            weapon = p4.weapon
        })
        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_INFERNO_SWORD_SPIN)

        local v4 = p4.chargedAttack.chargeTime >= 1.5 and p4.fromPlayer:GetAttribute("EmberUpgraded")

        if v4 ~= 0 and v4 == v4 and v4 ~= "" and v4 then
            task.wait(0.2)
            RuntimeLib.Promise.defer(function() -- line: 78
                -- upvalues: p4 (copy), KnitClient (copy), AnimationType (copy), EntityUtil (copy), ItemType (copy)
                local n1 = 0
                local v5 = false

                while true do
                    if v5 then
                        n1 += 1
                    else
                        v5 = true
                    end

                    if n1 < 3 then
                        local v6 = EntityUtil:getEntity(p4.fromPlayer)

                        if v6 ~= nil then
                            v6 = v6:getItemInHand()

                            if v6 ~= nil then
                                v6 = v6.Name
                            end
                        end

                        if v6 == ItemType.INFERNAL_SABER then
                            task.wait(0.3)
                            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_INFERNO_SWORD_SPIN)
                            continue
                        end

                        break
                    end

                    return
                end

                return nil
            end)
        end
    end)

    local track, v7

    ClientSyncEvents.SwordCharge:connect(function(p5) -- line: 111
        -- upvalues: p2 (copy), track (ref), v7 (ref), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), getItemMeta (copy), ItemType (copy)
        if p5.itemType ~= ItemType.INFERNAL_SABER then
            return nil
        end

        local chargingAudioPlayback = p2.chargingAudioPlayback

        if chargingAudioPlayback ~= nil then
            chargingAudioPlayback:Stop()
        end

        if p5.chargeState == ChargeState.Charging then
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

            local sword = getItemMeta(p5.itemType).sword

            if sword ~= nil then
                sword = sword.chargedAttack
            end

            if not sword then
                return nil
            end

            p2:playChargeAudio(Players.LocalPlayer.Character)
            track = Character:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.INFERNO_SWORD_CHARGE))
            track:Play()
            track:AdjustSpeed(1.83)
            track:GetMarkerReachedSignal("end"):Connect(function() -- line: 145
                -- upvalues: track (ref)
                local track2 = track

                if track2 ~= nil then
                    track2:AdjustSpeed(0)
                end
            end)
            v7 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_INFERNO_SWORD_CHARGE)

            if v7 then
                v7:GetMarkerReachedSignal("end"):Connect(function() -- line: 154
                    -- upvalues: v7 (ref)
                    local v8 = v7

                    if v8 ~= nil then
                        v8:AdjustSpeed(0)
                    end
                end)
            end

            p2.animationMaid:GiveTask(function() -- line: 161
                -- upvalues: track (ref), v7 (ref)
                local track2 = track

                if track2 ~= nil then
                    track2:Stop()
                end

                local track3 = track

                if track3 ~= nil then
                    track3:Destroy()
                end

                local v9 = v7

                if v9 ~= nil then
                    v9:Stop()
                end

                local v10 = v7

                if v10 ~= nil then
                    v10:Destroy()
                end
            end)
        elseif p5.chargeState == ChargeState.Charged then
            local chargingAudioPlayback = p2.chargingAudioPlayback

            if chargingAudioPlayback ~= nil then
                chargingAudioPlayback:Stop()
            end
        end

        if p5.chargeState ~= ChargeState.Idle then
            return
        end

        local track2 = track

        if track2 ~= nil then
            track2:Stop()
        end

        local track3 = track

        if track3 ~= nil then
            track3:Destroy()
        end

        local v11 = v7

        if v11 ~= nil then
            v11:Stop()
        end

        local v12 = v7

        if v12 ~= nil then
            v12:Destroy()
        end

        p2.animationMaid:DoCleaning()
    end)
end

function self.isRelevantItem(_, p7) -- line: 206
    -- upvalues: ItemType (copy)
    return p7.itemType == ItemType.INFERNAL_SABER
end

function self.onEnable(_, _) -- line: 209
end

function self.onDisable(_) -- line: 211
end

function self.playChargeAudio(p11, p12) -- line: 213
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local INFERNAL_SWORD_CHARGE = GameSound.INFERNAL_SWORD_CHARGE
    local v14 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p12)]

    if v14.ember then
        INFERNAL_SWORD_CHARGE = v14.ember.swordChargeSound
    end

    p11.chargingAudioPlayback = AudioManager:playAudio(INFERNAL_SWORD_CHARGE, {
        category = AudioCategory.GAMEPLAY
    })

    if p11.chargingAudioPlayback then
        p11.animationMaid:GiveTask(function() -- line: 224
            -- upvalues: p11 (copy)
            local chargingAudioPlayback = p11.chargingAudioPlayback

            if chargingAudioPlayback ~= nil then
                chargingAudioPlayback:Stop()
            end
        end)
    end
end

function self.playEffects(p13, p14) -- line: 232
    -- upvalues: GameQueryUtil (copy), KnitClient (copy), InOutExpo (copy), default (copy), Maid (copy), scaleModel (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), ModelUtil (copy)
    local v15 = EntityUtil:getEntity(p14)

    if v15 == nil then
        return nil
    end

    local v16 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.InfernalSwordSpin:Clone()

    clone:PivotTo(v15:getInstance():GetPrimaryPartCFrame())
    scaleModel(clone, 0.04)

    local v18 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v15:getInstance())]
    local ember = v18.ember

    if ember ~= nil then
        ember = ember.spinEffectColors
    end

    if ember then
        local ember = v18.ember

        if ember ~= nil then
            ember = ember.spinEffectColors.ring1
        end

        if ember then
            local ember = v18.ember

            if ember ~= nil then
                ember = ember.spinEffectColors.ring1
            end

            clone["ring.001"].Color = ember
        end

        local ember2 = v18.ember

        if ember2 ~= nil then
            ember2 = ember2.spinEffectColors.ring2
        end

        if ember2 then
            local ember = v18.ember

            if ember ~= nil then
                ember = ember.spinEffectColors.ring2
            end

            clone["ring.002"].Color = ember
        end

        local ember3 = v18.ember

        if ember3 ~= nil then
            ember3 = ember3.spinEffectColors.ring3
        end

        if ember3 then
            local ember = v18.ember

            if ember ~= nil then
                ember = ember.spinEffectColors.ring3
            end

            clone["ring.003"].Color = ember
        end
    end

    clone.Parent = Workspace

    for _, child in clone:GetChildren() do
        if child:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(child, true)
        end
    end

    ModelUtil.tweenModelSize(clone, 0, InOutExpo, 10)

    local n2 = 0
    local connection = RunService.Heartbeat:Connect(function(p15) -- line: 290
        -- upvalues: p13 (copy), v15 (copy), v16 (copy), clone (copy), n2 (ref), default (copy)
        v15:getInstance():GetPrimaryPartCFrame()

        if not p13:validPlayerConditions(v15) then
            v16:DoCleaning()

            return nil
        end

        n2 += p15

        if clone.PrimaryPart == nil then
            default.Error("Shield effect has no primary part")

            return nil
        end
    end)

    task.delay(0.1, function() -- line: 302
        -- upvalues: v16 (copy), clone (copy), connection (copy)
        v16:DoCleaning()
        connection:Disconnect()
        clone:Destroy()

        return nil
    end)
end

function self.validPlayerConditions(_, p17) -- line: 309
    -- upvalues: ItemType (copy)
    if not p17:isAlive() then
        return false
    end

    local v19 = p17:getItemInHand()

    if v19 ~= nil then
        v19 = v19.Name
    end

    if v19 == ItemType.INFERNAL_SABER then
        return p17:getInstance().PrimaryPart ~= nil
    end

    return false
end

KnitClient.CreateController(self.new())

return nil
