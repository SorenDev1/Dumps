-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, RandomUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.RandomUtil, out.AudioManager
local WatchCharacter = out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InExpo, Linear = v1.InExpo, v1.Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "screen-shake", "screen-shake-util").ScreenShakeUtil
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local KnockbackUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "knockback-util").KnockbackUtil
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local TinkerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "tinker", "tinker-util").TinkerBalance
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local TinkerArmorComponent = RuntimeLib.import(script, script.Parent, "tinker-armor-component").TinkerArmorComponent
local _ = {
    ItemType.WOOD_CHAINSAW,
    ItemType.IRON_CHAINSAW,
    ItemType.DIAMOND_CHAINSAW,
    ItemType.EMERALD_CHAINSAW,
    ItemType.VOID_CHAINSAW
}
local t1 = {
    BedwarsImageId.WOOD_TINKER_MECH,
    BedwarsImageId.IRON_TINKER_MECH,
    BedwarsImageId.DIAMOND_TINKER_MECH,
    BedwarsImageId.EMERALD_TINKER_MECH,
    BedwarsImageId.VOID_TINKER_MECH
}
local t2 = {
    GameSound.TINKER_FOOTSTEP_1,
    GameSound.TINKER_FOOTSTEP_2,
    GameSound.TINKER_FOOTSTEP_3,
    GameSound.TINKER_FOOTSTEP_4
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 52
        return "TinkerKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 58
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 62
    -- upvalues: Maid (copy), AnimationType (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy), t1 (copy)
    BaseKitController.constructor(p1, BedwarsKit.TINKER, {
        animations = {
            AnimationType.TINKER_PLACE_BLOCK,
            AnimationType.TINKER_BREAK_BLOCK,
            AnimationType.SIT_ON_DODO_BIRD,
            AnimationType.TINKER_AIM,
            AnimationType.TINKER_ATTACK,
            AnimationType.TINKER_HEAVY_ATTACK,
            AnimationType.SUMMON_SNOW
        },
        sounds = {
            GameSound.TINKER_FOOTSTEP_1,
            GameSound.TINKER_FOOTSTEP_2,
            GameSound.TINKER_FOOTSTEP_3,
            GameSound.TINKER_FOOTSTEP_4,
            GameSound.TINKER_MACHINE_DEPLOY,
            GameSound.TINKER_EXIT,
            GameSound.DRILL_ATTACK_1,
            GameSound.TINKER_HEAVY_ATTACK,
            GameSound.FIREWORK_LAUNCH,
            GameSound.DRILL_DEPLOY,
            GameSound.REPAIR_LOOP
        },
        imageIds = t1
    })
    p1.Name = "TinkerKitController"
    p1.userMap = {}
    p1.abilityMaid = Maid.new()
    p1.selfDestructionEnabled = false
    p1.whirlingDeathEnabled = false
    p1.mounted = false
    p1.handItemMap = {}
    p1.animationMap = {
        ["rbxassetid://4866397461"] = AnimationType.TINKER_PLACE_BLOCK,
        ["rbxassetid://6322507715"] = AnimationType.TINKER_BREAK_BLOCK
    }
    p1.lastAttack = -1
    p1.animationMaid = Maid.new()
    p1.aimAnimationMap = {}
    p1.footStepMaid = {}
    p1.tinkerSummonMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 85
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, p4) -- line: 88
    -- upvalues: Players (copy), ClientSyncEvents (copy), AbilityId (copy)
    p4:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p5) -- line: 89
        -- upvalues: Players (copy), AbilityId (copy)
        if p5.ability ~= AbilityId.TINKER_SELF_REPAIR then
            return nil
        end

        if Players.LocalPlayer:GetAttribute("SelfRepairing") == true then
            p5:setCancelled(true)
        end
    end))
end

function self.onKitLocalDeactivated(_) -- line: 98
end

function self.onKitReplicationActivated(p7, p8) -- line: 100
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), src2 (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), PlayerEntity (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), BedwarsKit (copy), getItemMeta (copy), default2 (copy), GameSound (copy), WeldUtil (copy), TinkerArmorComponent (copy), t2 (copy)
    WatchCharacter(function(p9, p10) -- line: 102
        -- upvalues: p7 (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy)
        if p9 ~= Players.LocalPlayer then
            return nil
        end

        local v4 = p10:WaitForChild("Humanoid", 3)

        if v4 ~= nil then
            v4 = v4:WaitForChild("Animator", 3)
        end

        if v4 then
            v4.AnimationPlayed:Connect(function(p11) -- line: 112
                -- upvalues: p7 (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy)
                if p7.userMap[Players.LocalPlayer] == nil then
                    return nil
                end

                local Animation = p11.Animation

                if Animation ~= nil then
                    Animation = Animation.Name
                end

                local v5 = Animation == "WalkAnim"

                if not v5 then
                    local Animation = p11.Animation

                    if Animation ~= nil then
                        Animation = Animation.Name
                    end

                    v5 = Animation == "RunAnim"
                end

                if v5 then
                    return nil
                end

                local Animation2 = p11.Animation

                if Animation2 ~= nil then
                    Animation2 = Animation2.AnimationId
                end

                if Animation2 == "" then
                    Animation2 = false
                end

                local v6 = not Animation2

                if not v6 then
                    local Animation = p11.Animation

                    if Animation ~= nil then
                        Animation = Animation.AnimationId
                    end

                    v6 = Animation == GameAnimationUtil:getAssetId(AnimationType.SIT_ON_DODO_BIRD)
                end

                if v6 then
                    return nil
                end

                local v7 = p7.animationMap[p11.Animation.AnimationId]
                local v8 = p7.userMap[Players.LocalPlayer]
                local v9 = if v7 == 0 then v7 elseif v7 == v7 then v7 and v8 else v7

                if v9 ~= 0 and v9 == v9 and v9 then
                    default2.Client:Get("TinkerAnimationRequest"):SendToServer({
                        animation = v7
                    })
                    KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v8, v7, 2, false)
                end

                p11:Stop()
                p11:Destroy()
            end)
        end
    end)
    default2.Client:Get("TinkerAnimation"):Connect(function(p12) -- line: 172
        -- upvalues: p7 (copy), KnitClient2 (copy), Players (copy)
        if p12.player == Players.LocalPlayer then
            return nil
        end

        local v10 = p7.userMap[p12.player]

        if not v10 then
            return
        end

        local MountAnimationController = KnitClient2.Controllers.MountAnimationController
        local animation, config = p12.animation, p12.config

        if config ~= nil then
            config = config.speed
        end

        local config2

        if p12 ~= nil then
            config2 = p12.config

            if config2 ~= nil then
                config2 = config2.looped
            end
        else
            config2 = p12
        end

        MountAnimationController:playAnimationInMount(v10, animation, config, config2)
    end)
    default2.Client:Get("TinkerAimAnimation"):Connect(function(p13) -- line: 196
        -- upvalues: p7 (copy), KnitClient2 (copy), Maid (copy), Players (copy), AnimationType (copy)
        if p13.player == Players.LocalPlayer then
            return nil
        end

        if p13.beginAiming then
            local v11 = Maid.new()
            local v12 = p7.userMap[p13.player]

            if not v12 then
                return nil
            end

            local v13 = KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v12, AnimationType.TINKER_AIM)

            if not v13 then
                return nil
            end

            v11:GiveTask(function() -- line: 212
                -- upvalues: v13 (copy)
                v13:AdjustSpeed(1)
            end)
            v11:GiveTask(v13:GetMarkerReachedSignal("stop"):Connect(function() -- line: 215
                -- upvalues: v13 (copy)
                v13:AdjustSpeed(0)
            end))
            p7.aimAnimationMap[p13.player] = v11
        else
            local v14 = p7.aimAnimationMap[p13.player]

            if not v14 then
                return nil
            end

            v14:DoCleaning()
        end
    end)
    p8:GiveTask(ClientSyncEvents.GenericMountMounted:connect(function(p14) -- line: 231
        -- upvalues: p7 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), src2 (copy), Players (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), getItemMeta (copy), GameSound (copy), WeldUtil (copy), TinkerArmorComponent (copy), t2 (copy)
        local tinker = string.match(p14.mountType, "tinker")
        local v15 = true

        if tinker == 0 then
        elseif tinker ~= tinker or tinker == "" then
        elseif tinker then
            local v16 = EntityUtil:getEntity(p14.player)

            if v16 then
                local v17 = v16:getHandItemInstanceFromCharacter()

                if v17 then
                    if not getItemMeta(v17.Name).sword then
                        local clone = v17:Clone()
                        local Handle = clone:FindFirstChild("Handle")

                        if Handle ~= nil then
                            Handle = Handle:FindFirstChild("RightGripAttachment")
                        end

                        if Handle then
                            Handle.Name = "Grip"
                        end

                        clone.Parent = p14.model
                        WeldUtil:weldAccessory(p14.model, clone)
                        p7.handItemMap[p14.model] = clone
                    end

                    v17:Destroy()
                end
            end

            v15 = false
        end

        if v15 then
            return
        end

        local v18 = p7:getSkin(p14.player)
        local TINKER_MACHINE_DEPLOY = GameSound.TINKER_MACHINE_DEPLOY
        local v19, v20

        if v18 then
            local v21 = BedwarsKitSkinMeta[v18]

            if v21 ~= nil then
                v21 = v21.tinker

                if v21 ~= nil then
                    v21 = v21.sound

                    if v21 ~= nil then
                        v21 = v21.spawn
                    end
                end
            end

            v19 = v21 ~= "" and v21 or TINKER_MACHINE_DEPLOY

            local v22 = BedwarsKitSkinMeta[v18]

            if v22 ~= nil then
                v22 = v22.tinker

                if v22 ~= nil then
                    v22 = v22.sound

                    if v22 ~= nil then
                        v22 = v22.footsteps
                    end
                end
            end

            v20 = v22 or t2
        else
            v19 = TINKER_MACHINE_DEPLOY
            v20 = t2
        end

        local Character = p14.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        local t6 = {
            position = Character
        }

        t6.category = AudioCategory.EFFECTS
        AudioManager:playAudio(v19, t6)
        p7.userMap[p14.player] = p14.model

        local v23 = KnitClient2.Controllers.FootstepsController:hookCharacter(p14.player, p14.player.Character, {
            walk = v20,
            run = v20
        })

        p7.footStepMaid[p14.player] = v23

        if p14.player ~= Players.LocalPlayer then
            return
        end

        p7.tinkerSummonMaid:DoCleaning()
        p7.mounted = true
        p7:mountSelfRepairAbility()

        if p7.selfDestructionEnabled then
            task.delay(0.5, function() -- line: 323
                -- upvalues: p7 (copy)
                p7:mountSelfDestructionAbility()
            end)
        end

        if p7.whirlingDeathEnabled then
            task.delay(0.2, function() -- line: 328
                -- upvalues: p7 (copy)
                p7:mountDeathWhirlAbility()
            end)
        end

        p7.abilityMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(TinkerArmorComponent, {
            player = p14.player
        })))

        local Character2 = Players.LocalPlayer.Character

        if Character2 ~= nil then
            Character2 = Character2:FindFirstChildOfClass("Humanoid")
        end

        if Character2 then
            Character2.CameraOffset = Vector3.new(0, 3, 0)
        end
    end))
    p8:GiveTask(ClientSyncEvents.GenericMountDismounted:connect(function(p15) -- line: 347
        -- upvalues: p7 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), GameSound (copy)
        local tinker = string.match(p15.mountType, "tinker")

        if tinker ~= 0 and tinker == tinker and tinker ~= "" and tinker then
            p7.userMap[p15.player] = nil

            local v24 = p7.footStepMaid[p15.player]

            if v24 ~= nil then
                v24:DoCleaning()
            end
        end

        local tinker2 = string.match(p15.mountType, "tinker")

        if tinker2 ~= 0 and tinker2 == tinker2 and tinker2 ~= "" then
            tinker2 = tinker2 and p15.player == Players.LocalPlayer
        end

        local v25, v26

        if tinker2 == 0 then
            v26 = true
        elseif tinker2 ~= tinker2 or tinker2 == "" then
            v26 = true
        elseif tinker2 then
            p7:dismountCleanUp()
            v25 = p7:getSkinMeta(p15.player)

            if v25 ~= nil then
                v25 = v25.tinker

                if v25 ~= nil then
                    v25 = v25.sound

                    if v25 ~= nil then
                        v25 = v25.exit
                    end
                end
            end

            v26 = false
        else
            v26 = true
        end

        if v26 then
            return
        end

        if v25 == "" or not v25 then
            v25 = GameSound.TINKER_EXIT
        end

        AudioManager:playAudio(v25, {
            category = AudioCategory.EFFECTS
        })

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChildOfClass("Humanoid")
        end

        if Character then
            Character.CameraOffset = Vector3.new(0, 0, 0)
        end
    end))
    p8:GiveTask(ClientSyncEvents.SwordSwing:connect(function(_) -- line: 392
        -- upvalues: p7 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), Workspace (copy), AnimationType (copy), GameSound (copy)
        local v27 = p7.userMap[Players.LocalPlayer]

        if not v27 or p7.lastAttack + 0.35 > Workspace:GetServerTimeNow() then
            return nil
        end

        p7.lastAttack = Workspace:GetServerTimeNow()

        local v28 = p7:getSkinMeta(Players.LocalPlayer)

        if v28 ~= nil then
            v28 = v28.tinker

            if v28 ~= nil then
                v28 = v28.sound

                if v28 ~= nil then
                    v28 = v28.attack
                end
            end
        end

        if v28 == "" or not v28 then
            v28 = GameSound.DRILL_ATTACK_1
        end

        AudioManager:playAudio(v28, {
            category = AudioCategory.EFFECTS
        })
        KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v27, AnimationType.TINKER_ATTACK, 1.85)
    end))
    default2.Client:Get("TinkerSwordSwing"):Connect(function(p17) -- line: 420
        -- upvalues: p7 (copy), KnitClient2 (copy), Players (copy), Workspace (copy), AnimationType (copy)
        if p17.player == Players.LocalPlayer then
            return nil
        end

        local v29 = p7.userMap[p17.player]

        if not v29 or p7.lastAttack + 0.4 > Workspace:GetServerTimeNow() then
            return nil
        end

        p7.lastAttack = Workspace:GetServerTimeNow()
        KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v29, AnimationType.TINKER_ATTACK, 1.5)
    end)
    default2.Client:Get("TinkerSelfDestruction"):Connect(function(p18) -- line: 436
        -- upvalues: p7 (copy)
        p7:selfDestructEffect(p18.player, p18.active, p18.endTime, p18.secret)
    end)
    default2.Client:Get("TinkerUnlockAbility"):Connect(function(p19) -- line: 439
        -- upvalues: p7 (copy), AbilityId (copy)
        local ability = p19.ability

        if ability == AbilityId.TINKER_SELF_DESTRUCTION then
            p7.selfDestructionEnabled = true
            p7:mountSelfDestructionAbility()
        elseif ability == AbilityId.WHIRLING_DEATH then
            p7.whirlingDeathEnabled = true
            p7:mountDeathWhirlAbility()
        end
    end)
    p8:GiveTask(ClientSyncEvents.HandItemRendered:connect(function(p20) -- line: 455
        -- upvalues: p7 (copy), Players (copy), getItemMeta (copy), WeldUtil (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p20.entity)

        if not PlayerFromCharacter then
            return nil
        end

        local v30 = p7.userMap[PlayerFromCharacter]

        if not v30 then
            return nil
        end

        local v31 = p7.handItemMap[v30]

        if v31 ~= nil then
            v31:Destroy()
        end

        if getItemMeta(p20.itemType).sword then
            p20.tool:Destroy()

            return nil
        end

        local clone = p20.tool:Clone()
        local Handle = clone:FindFirstChild("Handle")

        if Handle ~= nil then
            Handle = Handle:FindFirstChild("RightGripAttachment")
        end

        if Handle then
            Handle.Name = "Grip"
        end

        clone.Parent = v30
        WeldUtil:weldAccessory(v30, clone)
        p7.handItemMap[v30] = clone
        p20.tool:Destroy()
    end))
    p8:GiveTask(ClientSyncEvents.EntityChangeHeldItem:connect(function(p21) -- line: 489
        -- upvalues: p7 (copy), RuntimeLib (copy), PlayerEntity (copy)
        if not RuntimeLib.instanceof(p21.entity, PlayerEntity) then
            return
        end

        local v32 = p21.entity:getPlayer()
        local v33 = p7.userMap[v32]

        if not v33 then
            return nil
        end

        if not p21.item then
            local v34 = p7.handItemMap[v33]

            if v34 ~= nil then
                v34:Destroy()
            end
        end
    end))
    p8:GiveTask(ClientSyncEvents.BeginProjectileTargeting:connect(function(p22) -- line: 514
        -- upvalues: p7 (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), BedwarsKit (copy), default2 (copy)
        if p22:isCancelled() or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.TINKER) then
            return nil
        end

        local v35 = p7.userMap[Players.LocalPlayer]

        if not v35 then
            return nil
        end

        default2.Client:Get("TinkerAimRequest"):SendToServer({
            beginAiming = true
        })

        local v36 = KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v35, AnimationType.TINKER_AIM)

        if not v36 then
            return nil
        end

        p7.animationMaid:GiveTask(function() -- line: 534
            -- upvalues: v36 (copy)
            if v36 ~= nil then
                v36:AdjustSpeed(1)
            end
        end)
        p7.animationMaid:GiveTask(v36:GetMarkerReachedSignal("stop"):Connect(function() -- line: 540
            -- upvalues: v36 (copy)
            v36:AdjustSpeed(0)
        end))
    end))
    p8:GiveTask(ClientSyncEvents.ProjectileTargetingEnded:connect(function(_) -- line: 544
        -- upvalues: p7 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy), default2 (copy)
        if not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.TINKER) or not p7.userMap[Players.LocalPlayer] then
            return nil
        end

        default2.Client:Get("TinkerAimRequest"):SendToServer({
            beginAiming = false
        })
        p7.animationMaid:DoCleaning()
    end))
    p8:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p24) -- line: 559
        -- upvalues: p7 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameSound (copy)
        if p24.userCharacter ~= Players.LocalPlayer.Character or p24.ability ~= AbilityId.WHIRLING_DEATH then
            return
        end

        local TINKER_HEAVY_ATTACK = GameSound.TINKER_HEAVY_ATTACK
        local v37 = p7:getSkinMeta(Players.LocalPlayer)

        if v37 ~= nil then
            v37 = v37.tinker

            if v37 ~= nil then
                v37 = v37.sound

                if v37 ~= nil then
                    v37 = v37.spin
                end
            end
        end

        if v37 ~= "" then
            TINKER_HEAVY_ATTACK = v37 or TINKER_HEAVY_ATTACK
        end

        local v38 = p7.userMap[Players.LocalPlayer]

        if not v38 then
            return nil
        end

        KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v38, AnimationType.TINKER_HEAVY_ATTACK, 2)
        AudioManager:playAudio(TINKER_HEAVY_ATTACK, {
            category = AudioCategory.EFFECTS
        })
    end))
    default2.Client:Get("TinkerSummonEffect"):Connect(function(p25) -- line: 588
        -- upvalues: p7 (copy)
        p7:tinkerSummonEffect(p25.player, p25.mountType)
    end)
    p8:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("SelfRepairing"):Connect(function() -- line: 592
        -- upvalues: p7 (copy), Players (copy)
        local SelfRepairing = Players.LocalPlayer:GetAttribute("SelfRepairing")

        if SelfRepairing ~= 0 and SelfRepairing == SelfRepairing and SelfRepairing ~= "" and SelfRepairing then
            p7:startSelfRepairEffect()
        else
            p7:stopSelfRepairEffect()
        end
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 601
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 603
end

function self.onAbilityUsed(_, _, _) -- line: 605
end

function self.mountSelfRepairAbility(p33) -- line: 607
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    local abilityMaid = p33.abilityMaid
    local v39 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local TINKER_SELF_REPAIR = AbilityId.TINKER_SELF_REPAIR
    local t7 = {}

    for v40, v41 in AbilityMeta[AbilityId.TINKER_SELF_REPAIR].triggerConfig do
        t7[v40] = v41
    end

    abilityMaid:GiveTask(v39:enableAbility(TINKER_SELF_REPAIR, t7):expect())
    p33.enabledSelfRepairAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.TINKER_SELF_REPAIR)
end

function self.mountSelfDestructionAbility(p34) -- line: 618
    -- upvalues: Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), t1 (copy)
    if not p34.mounted then
        return nil
    end

    local TinkerMachineLevel = Players.LocalPlayer:GetAttribute("TinkerMachineLevel")

    if TinkerMachineLevel == nil then
        TinkerMachineLevel = 1
    end

    local v42 = t1[TinkerMachineLevel - 1 + 1]
    local abilityMaid = p34.abilityMaid
    local v43 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local TINKER_SELF_DESTRUCTION = AbilityId.TINKER_SELF_DESTRUCTION
    local t8 = {}

    for v44, v45 in AbilityMeta[AbilityId.TINKER_SELF_DESTRUCTION].triggerConfig do
        t8[v44] = v45
    end

    t8.abilityButton = {
        icon = v42
    }
    abilityMaid:GiveTask(v43:enableAbility(TINKER_SELF_DESTRUCTION, t8):expect())
end

function self.mountDeathWhirlAbility(p35) -- line: 640
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    if not p35.mounted then
        return nil
    end

    local abilityMaid = p35.abilityMaid
    local v46 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local WHIRLING_DEATH = AbilityId.WHIRLING_DEATH
    local t9 = {}

    for v47, v48 in AbilityMeta[AbilityId.WHIRLING_DEATH].triggerConfig do
        t9[v47] = v48
    end

    abilityMaid:GiveTask(v46:enableAbility(WHIRLING_DEATH, t9):expect())
end

function self.mountTinkerSummonAbility(p36) -- line: 653
    -- upvalues: Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), t1 (copy)
    local TinkerMachineLevel = Players.LocalPlayer:GetAttribute("TinkerMachineLevel")

    if TinkerMachineLevel == nil then
        TinkerMachineLevel = 1
    end

    local v49 = t1[TinkerMachineLevel - 1 + 1]
    local tinkerSummonMaid = p36.tinkerSummonMaid
    local v50 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local TINKER_SUMMON = AbilityId.TINKER_SUMMON
    local t10 = {}

    for v51, v52 in AbilityMeta[AbilityId.TINKER_SUMMON].triggerConfig do
        t10[v51] = v52
    end

    t10.abilityButton = {
        icon = v49
    }
    tinkerSummonMaid:GiveTask(v50:enableAbility(TINKER_SUMMON, t10):expect())
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(AbilityId.TINKER_SUMMON, 15)
end

function self.dismountCleanUp(p37) -- line: 673
    p37.mounted = false
    p37.abilityMaid:DoCleaning()
    p37:mountTinkerSummonAbility()
end

function self.selfDestructEffect(_, p39, p40, p41, p42) -- line: 678
    -- upvalues: AudioManager (copy), KnitClient (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnockbackUtil (copy), TinkerBalance (copy), default2 (copy), GameSound (copy)
    local v53 = KnitClient.Controllers.MountController:getMountModelFromPlayer(p39)
    local PrimaryPart

    if v53 ~= nil then
        PrimaryPart = v53.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.CFrame
        end
    else
        PrimaryPart = v53
    end

    if not (v53 and PrimaryPart) then
        return nil
    end

    local v54 = ReplicatedStorage.Assets.Mounts:FindFirstChild(v53.Name)

    if v54 ~= nil then
        v54 = v54:Clone()
    end

    if not v54 then
        return nil
    end

    make("Humanoid", {
        Parent = v54
    }):ChangeState(Enum.HumanoidStateType.Running)
    v54.PrimaryPart.CanCollide = true
    v54.PrimaryPart.Massless = false
    v54.PrimaryPart.CollisionGroup = "FallingBlocks"
    v54.PrimaryPart.CollisionGroup = "ItemDrops"
    v54:PivotTo(PrimaryPart)
    v54.PrimaryPart.Anchored = false
    v54.Parent = Workspace

    local v55 = make("Highlight", {
        Enabled = false,
        FillTransparency = 0.5,
        OutlineTransparency = 0,
        DepthMode = Enum.HighlightDepthMode.Occluded,
        FillColor = Color3.fromRGB(255, 59, 59),
        OutlineColor = Color3.fromRGB(255, 59, 59),
        Parent = v54
    })

    task.delay(0.5, function() -- line: 719
        -- upvalues: p41 (copy), v54 (ref), v55 (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.TNT_HISS_1, {
            position = v54.PrimaryPart.Position
        })

        local n1 = 0

        while v54 and Workspace:GetServerTimeNow() < p41 do
            if n1 % 2 == 0 then
                v55.Enabled = true
                AudioManager:playAudio(GameSound.COUNTDOWN_TICK, {
                    position = v54:GetPivot().Position
                })
            else
                v55.Enabled = false
            end

            task.wait(0.2 - n1 * 0.01)
            n1 += 1
        end
    end)

    local PrimaryPart2 = v54.PrimaryPart

    if PrimaryPart2 ~= nil then
        PrimaryPart2 = PrimaryPart2.Position
    end

    local PrimaryPart3 = PrimaryPart2
    local v56 = p40 and p42

    if v56 ~= "" and v56 then
        KnockbackUtil.applyKnockbackDirection(v54.PrimaryPart, v54.PrimaryPart.Mass, v54.PrimaryPart.CFrame.LookVector.Unit * 50, {
            horizontal = 1,
            vertical = 1
        })
        make("BodyForce", {
            Force = Vector3.new(0, v54.PrimaryPart:GetMass() * Workspace.Gravity * 0.5, 0),
            Parent = v54.PrimaryPart
        })

        local v58 = make("Part", {
            Transparency = 1,
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            CFrame = v54.PrimaryPart.CFrame,
            Parent = Workspace
        })

        make("AlignOrientation", {
            Parent = v58,
            Attachment0 = make("Attachment", {
                Parent = v58
            }),
            Attachment1 = make("Attachment", {
                Parent = v54.PrimaryPart
            })
        })

        if p39 == Players.LocalPlayer then
            local delay = task.delay
            local v61 = p41 - Workspace:GetServerTimeNow() - 0.2
            local v62 = v54

            delay(v61, function() -- line: 772
                -- upvalues: p42 (copy), PrimaryPart3 (ref), v58 (copy), v62 (copy), default2 (copy)
                local PrimaryPart = v62.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end

                local v63 = PrimaryPart or PrimaryPart3

                if v63 then
                    default2.Client:Get("TinkerActiveExplosion"):SendToServer({
                        position = v63,
                        secret = p42
                    })
                end

                v58:Destroy()
            end)
        end
    end

    task.delay(TinkerBalance.TIME_TO_SELF_DESTRUCT, function() -- line: 791
        -- upvalues: v54 (ref), PrimaryPart3 (ref)
        local PrimaryPart = v54.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        PrimaryPart3 = PrimaryPart
        v54:Destroy()
    end)

    return v54
end

function self.tinkerSummonEffect(p43, p44, p45) -- line: 801
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), InExpo (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), ScreenShakeUtil (copy), AnimationType (copy), GameAnimationUtil (copy), TinkerBalance (copy), GameSound (copy), EffectUtil (copy), t2 (copy)
    local Character = p44.Character
    local PrimaryPart

    if Character ~= nil then
        PrimaryPart = Character.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.CFrame
        end
    else
        PrimaryPart = Character
    end

    if not PrimaryPart then
        return nil
    end

    local v64 = ReplicatedStorage.Assets.Mounts:FindFirstChild(p45)

    if v64 ~= nil then
        v64 = v64:Clone()
    end

    if not v64 then
        return nil
    end

    local Pivot = Character:GetPivot()
    local LookVector = Character:GetPivot().LookVector
    local v65 = Vector3.new(5)
    local v66 = Pivot + Vector3.new(0, 35, 0) + LookVector * v65
    local Pivot2 = Character:GetPivot()
    local LookVector2 = Character:GetPivot().LookVector
    local v67 = Vector3.new(5)
    local v68 = Pivot2 + Vector3.new(0, 0, 0) + LookVector2 * v67

    v64.Parent = Workspace
    v64.PrimaryPart.Anchored = true
    v64:PivotTo(v66)
    AnimationUtil:playAnimation(p44, GameAnimationUtil:getAssetId(AnimationType.SUMMON_SNOW))

    local clone = ReplicatedStorage.Assets.Effects.NewYearsFireworkRocket:Clone()

    clone.Parent = Workspace
    clone:PivotTo(PrimaryPart)

    local v69 = PrimaryPart.Position + Vector3.new(0, 48, 0)

    default(1, Linear, function(p46) -- line: 846
        -- upvalues: PrimaryPart (ref), clone (copy), v69 (copy)
        local v70 = PrimaryPart.Position:Lerp(v69, p46)

        clone:PivotTo(CFrame.new(v70))
        clone.Transparency = p46
    end):Play()
    AudioManager:playAudio(GameSound.FIREWORK_LAUNCH, {
        position = PrimaryPart.Position
    })
    task.wait(0.5)

    local SUMMON_DURATION = TinkerBalance.SUMMON_DURATION

    default(SUMMON_DURATION, InExpo, function(p47) -- line: 858
        -- upvalues: v64 (ref)
        v64:PivotTo(p47)
    end, v64.PrimaryPart.CFrame, v68)
    task.delay(SUMMON_DURATION - 0.15, function() -- line: 862
        -- upvalues: p43 (copy), p44 (copy), v68 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), ScreenShakeUtil (copy), EffectUtil (copy), t2 (copy)
        local v71 = t2
        local v72 = p43:getSkinMeta(p44)

        if v72 ~= nil then
            v72 = v72.tinker

            if v72 ~= nil then
                v72 = v72.sound

                if v72 ~= nil then
                    v72 = v72.footsteps
                end
            end
        end

        if v72 then
            v71 = p43:getSkinMeta(p44).tinker.sound.footsteps
        end

        AudioManager:playAudio(RandomUtil.fromList(unpack(v71)), {
            position = v68.Position,
            category = AudioCategory.EFFECTS
        })

        local clone = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

        clone.Parent = Workspace
        clone.CFrame = v68
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 3
        })
        ScreenShakeUtil.shake(v68.Position, Vector3.new(0, -1, 0), {
            duration = 0.22,
            magnitude = 0.6
        })
    end)
    task.delay(SUMMON_DURATION + 0.4, function() -- line: 896
        -- upvalues: v64 (ref)
        v64:Destroy()
    end)
end

function self.startSelfRepairEffect(p48) -- line: 900
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.DRILL_DEPLOY)
    p48.selfRepairingAudioPlayback = AudioManager:playAudio(GameSound.REPAIR_LOOP, {
        looped = true,
        volumeMultiplier = 0.5,
        category = AudioCategory.EFFECTS
    })

    local v73 = KnitClient.Controllers.MountController:getMountModelFromPlayer(Players.LocalPlayer)

    if v73 ~= nil then
        local PrimaryPart = v73.PrimaryPart

        if PrimaryPart ~= nil then
            local Descendants = PrimaryPart:GetDescendants()

            local function v74(p49) -- line: 913
                if p49:IsA("ParticleEmitter") then
                    p49.Enabled = true
                end
            end

            for v75, v76 in Descendants do
                local _ = v75 - 1

                if v76:IsA("ParticleEmitter") then
                    v76.Enabled = true
                end
            end
        end
    end
end

function self.stopSelfRepairEffect(p50) -- line: 924
    -- upvalues: KnitClient (copy), Players (copy)
    local selfRepairingAudioPlayback = p50.selfRepairingAudioPlayback

    if selfRepairingAudioPlayback ~= nil then
        selfRepairingAudioPlayback:Stop()
    end

    local selfRepairingAudioPlayback2 = p50.selfRepairingAudioPlayback

    if selfRepairingAudioPlayback2 ~= nil then
        selfRepairingAudioPlayback2:Destroy()
    end

    local v77 = KnitClient.Controllers.MountController:getMountModelFromPlayer(Players.LocalPlayer)

    if v77 ~= nil then
        local PrimaryPart = v77.PrimaryPart

        if PrimaryPart ~= nil then
            local Descendants = PrimaryPart:GetDescendants()

            local function v78(p51) -- line: 939
                if p51:IsA("ParticleEmitter") then
                    p51.Enabled = false
                end
            end

            for v79, v80 in Descendants do
                local _ = v79 - 1

                if v80:IsA("ParticleEmitter") then
                    v80.Enabled = false
                end
            end
        end
    end
end

function self.getSkin(_, p53) -- line: 950
    -- upvalues: KnitClient (copy)
    return if p53.Character then KnitClient.Controllers.KitSkinController:getKitSkin(p53.Character) else nil
end

function self.getSkinMeta(p54, p55) -- line: 957
    -- upvalues: BedwarsKitSkinMeta (copy)
    local v81 = p54:getSkin(p55)

    return if v81 then BedwarsKitSkinMeta[v81] else nil
end

KnitClient.CreateController(self.new())

return nil
