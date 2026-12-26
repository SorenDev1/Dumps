-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.AudioManager
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "random-util").RandomUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, StarterPlayer, Workspace = services.Players, services.StarterPlayer, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ScytheUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "weapons", "scythe-util").ScytheUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "ScytheController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "ScytheController"
    p1.transparencyModifier = {
        transparency = 0.75
    }
    p1.readyTime = -1
    p1.animationMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 56
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), RandomUtil (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), StarterPlayer (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), ChargeState (copy), EntityUtil (copy), ScytheUtil (copy), InventoryUtil (copy), getItemMeta (copy), default (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.SCYTHE_SLASH_1,
            AnimationType.SCYTHE_SLASH_2,
            AnimationType.SCYTHE_SLASH_1_FP,
            AnimationType.SCYTHE_SLASH_2_FP,
            AnimationType.SCYTHE_SPIN_FP,
            AnimationType.SCYTHE_SPIN,
            AnimationType.SCYTHE_PULL_1,
            AnimationType.SCYTHE_PULL_1_FP
        },
        sounds = {
            GameSound.SCYTHE_PULL_1,
            GameSound.SCYTHE_PULL_2,
            GameSound.SCYTHE_SWING_1,
            GameSound.SCYTHE_SWING_2,
            GameSound.SCYTHE_SPIN_1,
            GameSound.SCYTHE_SPIN_2,
            GameSound.SCYTHE_SPIN_3
        }
    })
    ClientSyncEvents.SwordSwing:connect(function(p3) -- line: 63
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), EntityUtil (copy), ScytheUtil (copy), InventoryUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p2.readyTime > Workspace:GetServerTimeNow() or p3:isCancelled() then
            return nil
        end

        local v3 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3.itemType
        end

        if not ScytheUtil:isScythe(v3) or not ScytheUtil:isScythe(p3.swordType) then
            return nil
        end

        local v4 = EntityUtil:getLocalPlayerEntity()

        if not v4 then
            return nil
        end

        if p3.chargedAttack and p3.chargedAttack.chargeRatio >= 1 and (not StatusEffectUtil:isActive(v4:getInstance(), StatusEffectType.GROUNDED) or not StatusEffectUtil:isActive(v4:getInstance(), StatusEffectType.FROSTED)) then
            p3:setCancelled(true)

            return nil
        end

        local IsCasting = Players.LocalPlayer:GetAttribute("IsCasting")

        if IsCasting ~= 0 and IsCasting == IsCasting and IsCasting ~= "" and IsCasting then
            return nil
        end

        p2.readyTime = Workspace:GetServerTimeNow() + 0.4
        p2:playLocalAnimation()

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local targetEntity = p3.targetEntity

        if targetEntity ~= nil then
            targetEntity = targetEntity:getInstance().PrimaryPart

            if targetEntity ~= nil then
                targetEntity = targetEntity.Position
            end
        end

        if Character and targetEntity then
            Character.CFrame = CFrame.new(Character.Position, targetEntity)
        end
    end)
    default.Client:Get("ScytheAttacks"):Connect(function(p4) -- line: 112
        -- upvalues: p2 (copy), EntityUtil (copy)
        p2:playAudio(p4.player, p4.count)

        if EntityUtil:getEntity(p4.player) then
            return
        end

        return nil
    end)
    default.Client:Get("ScytheApplyState"):Connect(function(p5) -- line: 120
        -- upvalues: p2 (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), RandomUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if p5.player ~= Players.LocalPlayer then
            local v5 = AnimationUtil:playAnimation(p5.player, GameAnimationUtil:getAssetId(AnimationType.SCYTHE_SPIN))

            if v5 ~= nil then
                v5:AdjustSpeed(1.5)
            end

            local t4 = {
                GameSound.SCYTHE_SPIN_1,
                GameSound.SCYTHE_SPIN_2,
                GameSound.SCYTHE_SPIN_3
            }
            local Character = p5.player.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            if Character then
                AudioManager:playAudio(RandomUtil.fromList(unpack(t4)), {
                    rollOffMaxDistance = 25,
                    volumeMultiplier = 0.7,
                    position = Character,
                    category = AudioCategory.COSMETICS
                })
            end
        end

        p2:applyStateEffect(p5.player, 0.7)
    end)
    ClientSyncEvents.SwordChargedSwing:connect(function(p6) -- line: 148
        -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), RandomUtil (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), StarterPlayer (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), EntityUtil (copy), ScytheUtil (copy), default (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if not (p6.weapon and ScytheUtil:isScythe(p6.weapon.Name)) then
            return nil
        end

        if not (p6.chargedAttack.chargeTime >= BalanceFile.SCYTHE_MAX_CHARGE_DURATION) then
            return
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.AssemblyMass
            end
        end

        local Character2 = Players.LocalPlayer.Character

        if Character2 ~= nil then
            Character2 = Character2.PrimaryPart

            if Character2 ~= nil then
                Character2 = Character2.CFrame.LookVector.Unit
            end
        end

        local Character3 = Players.LocalPlayer.Character

        if Character == 0 or Character ~= Character or not Character or not Character2 or not Character3 then
            return nil
        end

        local v6 = Character2.Unit * (30 * Character)

        default.Client:Get("ScytheDash"):SendToServer({
            direction = Character2
        })

        local v7 = EntityUtil:getLocalPlayerEntity()

        if v7 and not StatusEffectUtil:isActive(v7:getInstance(), StatusEffectType.GROUNDED) and not StatusEffectUtil:isActive(v7:getInstance(), StatusEffectType.FROSTED) then
            Character3.Humanoid.JumpHeight = 0.1
            Character3.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            Character3.HumanoidRootPart:ApplyImpulse(v6)
            KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
        end

        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.SCYTHE_SPIN_FP)

        local v8 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.SCYTHE_SPIN))

        if v8 ~= nil then
            v8:AdjustSpeed(1.5)
        end

        task.delay(0.15, function() -- line: 192
            -- upvalues: AudioCategory (copy), AudioManager (copy), RandomUtil (copy), Players (copy), default (copy), GameSound (copy)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            if Character then
                default.Client:Get("ScytheSpin"):SendToServer({
                    position = Character
                })
            end

            local t5 = {
                GameSound.SCYTHE_SPIN_1,
                GameSound.SCYTHE_SPIN_2,
                GameSound.SCYTHE_SPIN_3
            }

            AudioManager:playAudio(RandomUtil.fromList(unpack(t5)), {
                rollOffMaxDistance = 25,
                volumeMultiplier = 0.7,
                category = AudioCategory.COSMETICS
            })
        end)
    end)
    ClientSyncEvents.SwordCharge:connect(function(p7) -- line: 216
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), ScytheUtil (copy), getItemMeta (copy), GameSound (copy)
        if not ScytheUtil:isScythe(p7.itemType) or p7:isCancelled() then
            return nil
        end

        getItemMeta(p7.itemType)

        local track, v9
        local chargeState = p7.chargeState

        if chargeState == ChargeState.Charged then
            if Players.LocalPlayer.Character then
            end
        elseif chargeState == ChargeState.Charging then
            local ServerTimeNow = Workspace:GetServerTimeNow()

            p2.chargingStartTime = ServerTimeNow
            task.delay(1, function() -- line: 240
                -- upvalues: ServerTimeNow (copy), p2 (copy), AudioManager (copy), GameSound (copy)
                if ServerTimeNow == p2.chargingStartTime then
                    AudioManager:playAudio(GameSound.SWORD_CHARGE_READY)
                end
            end)
            task.delay(0.2, function() -- line: 245
                -- upvalues: p7 (copy), track (ref), v9 (ref), ServerTimeNow (copy), p2 (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), getItemMeta (copy)
                if ServerTimeNow ~= p2.chargingStartTime then
                    return nil
                end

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

                local sword = getItemMeta(p7.itemType).sword

                if sword ~= nil then
                    sword = sword.chargedAttack
                end

                if not sword then
                    return nil
                end

                track = Character:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.HEAVENLY_SWORD_CHARGE))
                track:Play()
                track:AdjustSpeed(1)
                track:GetMarkerReachedSignal("end"):Connect(function() -- line: 273
                    -- upvalues: track (ref)
                    local track2 = track

                    if track2 ~= nil then
                        track2:AdjustSpeed(0)
                    end
                end)
                v9 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_HEAVENLY_SWORD_CHARGE)

                if v9 then
                    v9:GetMarkerReachedSignal("end"):Connect(function() -- line: 282
                        -- upvalues: v9 (ref)
                        local v10 = v9

                        if v10 ~= nil then
                            v10:AdjustSpeed(0)
                        end
                    end)
                end
            end)
            p2.animationMaid:GiveTask(function() -- line: 290
                -- upvalues: track (ref), v9 (ref)
                local track2 = track

                if track2 ~= nil then
                    track2:Stop()
                end

                local track3 = track

                if track3 ~= nil then
                    track3:Destroy()
                end

                local v11 = v9

                if v11 ~= nil then
                    v11:Stop()
                end

                local v12 = v9

                if v12 ~= nil then
                    v12:Destroy()
                end
            end)
        elseif chargeState == ChargeState.Idle then
            p2.chargingStartTime = nil
            p2.animationMaid:DoCleaning()
        end
    end)
end

function self.playAudio(_, p9, p10) -- line: 334
    -- upvalues: AudioCategory (copy), AudioManager (copy), RandomUtil (copy), Players (copy), ScytheUtil (copy)
    local Character = p9.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local v13 = ScytheUtil:getAnimation(p10)

    if v13 ~= nil then
        v13 = v13.sound
    end

    if not v13 or #v13 == 0 then
        return nil
    end

    local v14 = RandomUtil.fromList(unpack(v13))

    if v14 == "" or not v14 then
        return nil
    end

    if p9 == Players.LocalPlayer then
        AudioManager:playAudio(v14, {
            volumeMultiplier = 0.7,
            category = AudioCategory.COSMETICS
        })
    else
        AudioManager:playAudio(v14, {
            rollOffMaxDistance = 25,
            volumeMultiplier = 0.7,
            position = Character,
            category = AudioCategory.COSMETICS
        })
    end
end

function self.playLocalAnimation(_) -- line: 372
    -- upvalues: AnimationUtil (copy), KnitClient (copy), Players (copy), GameAnimationUtil (copy), ScytheUtil (copy), getItemMeta (copy), ItemType (copy)
    local ScytheCount = Players.LocalPlayer:GetAttribute("ScytheCount")

    if ScytheCount == nil then
        ScytheCount = 0
    end

    local v16 = ScytheUtil:getAnimation(ScytheCount % #ScytheUtil:getScytheAttackSequence())

    if not v16 then
        return nil
    end

    local fpAnimation = v16.fpAnimation

    if fpAnimation ~= 0 and fpAnimation == fpAnimation and fpAnimation then
        KnitClient.Controllers.ViewmodelController:playAnimation(v16.fpAnimation)
    end

    local v17 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(v16.animation))
    local sword = getItemMeta(ItemType.STONE_SCYTHE).sword

    if sword ~= nil then
        sword = sword.attackSpeed
    end

    local v18 = if v17 == nil then v17 else v17.Length
    local v19 = if v18 == 0 then v18 elseif v18 == v18 then v18 and sword else v18

    if v19 ~= 0 and v19 == v19 and v19 and v17 ~= nil then
        v17:AdjustSpeed(v18 / sword)
    end
end

function self.applyStateEffect(p12, p13, p14) -- line: 409
    -- upvalues: KnitClient (copy)
    if p13.Character then
        KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(p13.Character):addModifier(p12.transparencyModifier)
        task.delay(p14, function() -- line: 412
            -- upvalues: p12 (copy), p13 (copy)
            p12:removeState(p13)
        end)
    end
end

function self.removeState(p15, p16) -- line: 417
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(p16.Character):removeModifier(p15.transparencyModifier)
end

function self.isRelevantItem(_, p18) -- line: 420
    -- upvalues: ScytheUtil (copy)
    return ScytheUtil:isScythe(p18.itemType)
end

function self.onEnable(p19, _, _) -- line: 423
    -- upvalues: Flamework (copy), AbilityId (copy)
    p19:setupDestroyableYield(function() -- line: 424
        -- upvalues: Flamework (copy), AbilityId (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SCYTHE_DASH_AND_SPIN, nil):expect()
    end)
end

function self.onDisable(_) -- line: 428
end

KnitClient.CreateController(self.new())

return nil
