-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, AnimationUtil, AudioManager = out.AbilityState, out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "target-selector", "target-selector-util")
local TargetSelector, TargetType = v1.TargetSelector, v1.TargetType
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local findSurfacePosition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util").findSurfacePosition
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local NecromancerSummonType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "necromancer", "necromancer-kit-util").NecromancerSummonType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local NecromancerStaffUiBase = RuntimeLib.import(script, script.Parent, "ui", "necromancer-staff-base").NecromancerStaffUiBase
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "NecromancerStaffController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: Maid (copy), HandKnitController (copy), NecromancerSummonType (copy)
    HandKnitController.constructor(p1)
    p1.Name = "NecromancerStaffController"
    p1.maid = Maid.new()
    p1.summonMode = NecromancerSummonType.MELEE
    p1.animationCooldown = -1
end

function self.KnitStart(p2) -- line: 56
    -- upvalues: AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), TargetSelector (copy), HandKnitController (copy), ClientStore (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), findSurfacePosition (copy), BedwarsKitSkin (copy), NecromancerSummonType (copy), ItemType (copy), default (copy), GameSound (copy), EffectUtil (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 58
        -- upvalues: p2 (copy), AnimationUtil (copy), AudioManager (copy), Players (copy), Workspace (copy), ClientStore (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), NecromancerSummonType (copy), GameSound (copy)
        if p3.ability ~= AbilityId.NECROMANCER_SWAP or p3.userCharacter ~= Players.LocalPlayer.Character then
            return
        end

        if p2.summonMode == NecromancerSummonType.MELEE then
            p2.summonMode = NecromancerSummonType.PROJECTILE
            AudioManager:playAudio(GameSound.WARLOCK_HEAL_START)
            ClientStore:dispatch({
                type = "NecromancerSetMode",
                necromancerSummonMode = p2.summonMode
            })

            if Workspace:GetServerTimeNow() > p2.animationCooldown then
                AnimationUtil:playAnimation(Players.LocalPlayer.Character, GameAnimationUtil:getAssetId(AnimationType.NECROMANCER_SWAP))
                p2.animationCooldown = Workspace:GetServerTimeNow() + 1
            end
        else
            p2.summonMode = NecromancerSummonType.MELEE
            AudioManager:playAudio(GameSound.WARLOCK_SIPHON_START)
            ClientStore:dispatch({
                type = "NecromancerSetMode",
                necromancerSummonMode = p2.summonMode
            })

            if Workspace:GetServerTimeNow() > p2.animationCooldown then
                AnimationUtil:playAnimation(Players.LocalPlayer.Character, GameAnimationUtil:getAssetId(AnimationType.WIZARD_LIGHTNING_STRIKE_CAST))
                p2.animationCooldown = Workspace:GetServerTimeNow() + 1
            end
        end
    end)
    ClientSyncEvents.BeginProjectileTargeting:connect(function(p4) -- line: 85
        -- upvalues: Players (copy), ItemType (copy)
        local v4 = p4.handItem.itemType == ItemType.NECROMANCER_STAFF

        if v4 then
            local SkeletonCount = Players.LocalPlayer:GetAttribute("SkeletonCount")

            if SkeletonCount == 0 then
                SkeletonCount = false
            elseif SkeletonCount ~= SkeletonCount or SkeletonCount == "" then
                SkeletonCount = false
            end

            v4 = not SkeletonCount
        end

        if v4 then
            p4:setCancelled(true)
        end
    end)
    ClientSyncEvents.ProjectileHit:connect(function(p5) -- line: 95
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), findSurfacePosition (copy), BedwarsKitSkin (copy), GameSound (copy), EffectUtil (copy)
        if p5:isCancelled() or p5.projectileType ~= "deploy_skeleton" or not p5.shooter then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5.shooter:getInstance())

        if not PlayerFromCharacter then
            return nil
        end

        p2:playSummonAnimation(PlayerFromCharacter)

        local clone = ReplicatedStorage.Assets.Effects.NecromancerExplosion:Clone()

        clone.Parent = Workspace
        clone:PivotTo(p5.hitData.hitCFrame)
        EffectUtil:playEffects({
            clone
        }, nil)
        task.delay(2, function() -- line: 111
            -- upvalues: clone (copy)
            clone:Destroy()
        end)

        local v5 = KnitClient.Controllers.KitSkinController:getKitSkin(p5.shooter:getInstance())
        local CRYPT_SUMMON_SKELETON = GameSound.CRYPT_SUMMON_SKELETON
        local clone2, clone3

        if v5 == BedwarsKitSkin.NECROMANCER_CHRISTMAS then
            clone2 = ReplicatedStorage.Assets.Effects.SkeletonSummonChristmas:Clone()
            clone3 = clone2
            CRYPT_SUMMON_SKELETON = GameSound.CRYPT_SUMMON_SKELETON_XMAS
        elseif v5 == BedwarsKitSkin.CRYPTWRECKED then
            clone2 = ReplicatedStorage.Assets.Effects.SkeletonSummonCryptwrecked:Clone()
            clone3 = clone2
            CRYPT_SUMMON_SKELETON = GameSound.CRYPT_SUMMON_SKELETON_CRYPTWRECKED
        else
            clone2 = ReplicatedStorage.Assets.Effects.SummoningSmoke:Clone()
            clone3 = clone2
        end

        clone2.Parent = Workspace

        local v6 = findSurfacePosition(p5.hitData.hitCFrame.Position)

        if not v6 then
            return nil
        end

        AudioManager:playAudio(CRYPT_SUMMON_SKELETON, {
            position = v6
        })
        clone2.Position = v6
        EffectUtil:playEffects({
            clone2
        }, nil)
        task.delay(6, function() -- line: 139
            -- upvalues: clone3 (ref)
            clone3:Destroy()
        end)
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p6) -- line: 143
        -- upvalues: Players (copy), TargetSelector (copy), AbilityId (copy), default (copy)
        if p6.userCharacter == Players.LocalPlayer.Character and p6.ability == AbilityId.NECROMANCER_SKELETONS_ATTACK then
            local v7 = TargetSelector:getTargetEntity()

            if not v7 then
                p6:setCancelled(true)

                return nil
            end

            default.Client:Get("NecromancerSelectTarget"):SendToServer({
                target = v7:getInstance()
            })
        end
    end)
    default.Client:Get("NecromancerRecall"):Connect(function(p7) -- line: 155
        -- upvalues: AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkin (copy), GameSound (copy), EffectUtil (copy)
        local Character = p7.caster.Character

        if not Character then
            return nil
        end

        local v8 = KnitClient.Controllers.KitSkinController:getKitSkin(Character)
        local CRYPT_SUMMON_SKELETON = GameSound.CRYPT_SUMMON_SKELETON
        local SkeletonSummonChristmas, SkeletonSummonChristmas2

        if v8 == BedwarsKitSkin.NECROMANCER_CHRISTMAS then
            SkeletonSummonChristmas = ReplicatedStorage.Assets.Effects.SkeletonSummonChristmas
            SkeletonSummonChristmas2 = SkeletonSummonChristmas
            CRYPT_SUMMON_SKELETON = GameSound.CRYPT_SUMMON_SKELETON_XMAS
        elseif v8 == BedwarsKitSkin.CRYPTWRECKED then
            SkeletonSummonChristmas = ReplicatedStorage.Assets.Effects.SkeletonSummonCryptwrecked
            SkeletonSummonChristmas2 = SkeletonSummonChristmas
            CRYPT_SUMMON_SKELETON = GameSound.CRYPT_SUMMON_SKELETON_CRYPTWRECKED
        else
            SkeletonSummonChristmas = ReplicatedStorage.Assets.Effects.SummoningSmoke
            SkeletonSummonChristmas2 = SkeletonSummonChristmas
        end

        local clone = SkeletonSummonChristmas:Clone()

        clone.Position = p7.targetPos - Vector3.new(0, 2, 0)
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil)
        task.delay(3, function() -- line: 178
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
        AnimationUtil:playAnimation(Character, GameAnimationUtil:getAssetId(AnimationType.HALLOWEEN_BOSS_CAST))
        AudioManager:playAudio(CRYPT_SUMMON_SKELETON, {
            position = p7.targetPos
        })

        local skeletons = p7.skeletons

        local function v9(p8) -- line: 186
            -- upvalues: SkeletonSummonChristmas2 (ref), Maid (copy), RunService (copy), Workspace (copy)
            local v10 = Maid.new()
            local clone = SkeletonSummonChristmas2:Clone()

            clone.Parent = Workspace

            local v11 = clone:WaitForChild("Circle", 1)

            if v11 then
                local Children = v11:GetChildren()

                local function v12(p9) -- line: 193
                    if p9:IsA("ParticleEmitter") then
                        p9:Emit(1)
                    end
                end

                for v13, v14 in Children do
                    local _ = v13 - 1

                    if v14:IsA("ParticleEmitter") then
                        v14:Emit(1)
                    end
                end
            end

            v10:GiveTask(clone)
            v10:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 203
                -- upvalues: p8 (copy), clone (copy), Workspace (copy)
                local PrimaryPart = p8.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end

                if not PrimaryPart or clone.Parent ~= Workspace then
                    return nil
                end

                clone.Position = PrimaryPart - Vector3.new(0, 2, 0)
            end))
            task.delay(1.5, function() -- line: 215
                -- upvalues: v10 (copy)
                v10:DoCleaning()
            end)
        end

        for v15, v16 in skeletons do
            v9(v16, v15 - 1, skeletons)
        end
    end)
end

function self.isRelevantItem(_, p12) -- line: 224
    -- upvalues: ItemType (copy)
    return p12.itemType == ItemType.NECROMANCER_STAFF
end

function self.onEnable(p13, _, _) -- line: 227
    -- upvalues: Flamework (copy), AbilityState (copy), ClientSyncEvents (copy), TargetSelector (copy), TargetType (copy), AbilityId (copy), AbilityMeta (copy), CooldownId (copy), EntityUtil (copy), NecromancerSummonType (copy), NecromancerStaffUiBase (copy)
    p13:setupYield(function() -- line: 229
        -- upvalues: p13 (copy), Flamework (copy), AbilityId (copy), AbilityMeta (copy)
        local maid = p13.maid
        local v17 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local NECROMANCER_RECALL_SKELETONS = AbilityId.NECROMANCER_RECALL_SKELETONS
        local t4 = {}

        for v18, v19 in AbilityMeta[AbilityId.NECROMANCER_RECALL_SKELETONS].triggerConfig do
            t4[v18] = v19
        end

        maid:GiveTask(v17:enableAbility(NECROMANCER_RECALL_SKELETONS, t4):expect())

        return function() -- line: 238
            -- upvalues: p13 (copy)
            p13.maid:DoCleaning()
        end
    end)
    p13:setupYield(function() -- line: 242
        -- upvalues: p13 (copy), Flamework (copy), AbilityId (copy), AbilityMeta (copy)
        local maid = p13.maid
        local v20 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local NECROMANCER_SKELETONS_ATTACK = AbilityId.NECROMANCER_SKELETONS_ATTACK
        local t5 = {}

        for v21, v22 in AbilityMeta[AbilityId.NECROMANCER_SKELETONS_ATTACK].triggerConfig do
            t5[v21] = v22
        end

        maid:GiveTask(v20:enableAbility(NECROMANCER_SKELETONS_ATTACK, t5):expect())
        p13.targetAbilityRef = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.NECROMANCER_SKELETONS_ATTACK)

        return function() -- line: 252
            -- upvalues: p13 (copy)
            p13.maid:DoCleaning()
        end
    end)
    p13:setupYield(function() -- line: 256
        -- upvalues: p13 (copy), Flamework (copy)
        local v23 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
            action = "KitPrimary",
            actionId = "necromancer-swap",
            boundFunction = function(_, p17, _) -- boundFunction | line: 260
                -- upvalues: p13 (copy)
                if p17 == Enum.UserInputState.Begin then
                    p13:swap()
                end
            end
        })

        return function() -- line: 266
            -- upvalues: v23 (copy)
            v23:DoCleaning()
        end
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "NecromancerStaffBase",
        app = NecromancerStaffUiBase
    }, {
        ChangeAbility = function(_) -- ChangeAbility | line: 274
            -- upvalues: p13 (copy)
            return p13:swap()
        end,
        Modes = {
            NecromancerSummonType.MELEE,
            NecromancerSummonType.PROJECTILE
        }
    })
    TargetSelector:enableTargetSelector(TargetType.ENTITY, {
        requireSight = true,
        distance = 30,
        callback = function(p20) -- callback | line: 282
            -- upvalues: EntityUtil (copy)
            return EntityUtil:entityReceivesDamageAsPlayer(p20)
        end
    })

    if not TargetSelector:getTargetEntity() and p13.targetAbilityRef then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p13.targetAbilityRef, AbilityState.DISABLED)
    end

    p13.maid:GiveTask(ClientSyncEvents.NewSelectorTarget:connect(function(p21) -- line: 289
        -- upvalues: p13 (copy), Flamework (copy), AbilityState (copy), AbilityId (copy), CooldownId (copy)
        if not p13.targetAbilityRef then
            p13.targetAbilityRef = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.NECROMANCER_SKELETONS_ATTACK)
        end

        if not p13.targetAbilityRef then
            return nil
        end

        if not p21.target or p13.targetAbilityRef.abilityState ~= AbilityState.DISABLED then
            if not (p21.target or p13.targetAbilityRef.abilityState ~= AbilityState.READY and p13.targetAbilityRef.abilityState ~= AbilityState.ON_COOLDOWN) then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p13.targetAbilityRef, AbilityState.DISABLED)
            end
        elseif Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.NECROMANCER_SKELETON_MARK) > 0 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p13.targetAbilityRef, AbilityState.ON_COOLDOWN)
        else
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p13.targetAbilityRef, AbilityState.READY)
        end
    end))
end

function self.onDisable(p22) -- line: 307
    -- upvalues: Flamework (copy), TargetSelector (copy)
    p22.maid:DoCleaning()
    TargetSelector:disableTargetSelector()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("NecromancerStaffBase")
end

function self.playSummonAnimation(_, p24) -- line: 312
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    AnimationUtil:playAnimation(p24, GameAnimationUtil:getAssetId(AnimationType.NECROMANCER_SUMMON), {
        looped = false
    })
end

function self.swap(p25) -- line: 317
    -- upvalues: Flamework (copy), AbilityId (copy)
    if not p25:isEnabled() then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.NECROMANCER_SWAP)
end

KnitClient.CreateController(self.new())

return nil
