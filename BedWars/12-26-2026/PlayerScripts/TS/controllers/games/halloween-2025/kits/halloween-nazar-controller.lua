-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local AbilityState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AbilityState
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local LifeForceAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").LifeForceAttr
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local NazarKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "nazar", "nazar-kit-balance").NazarKitBalance
local HalloweenBalanceConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-balance-config").HalloweenBalanceConfig
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local ArmorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "armor-util").ArmorUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local LifeForceUi = RuntimeLib.import(script, script.Parent.Parent.Parent, "bedwars", "kit", "kits", "nazar", "life-force-ui").LifeForceUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "HalloweenNazarController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2025_EVENT_PVE })
    p1.Name = "HalloweenNazarController"
    p1.lifeForceUiMaid = Maid.new()
    p1.lifeForceUiKey = "LifeForceUI"
    p1.isStatusEffectActive = false
    p1.inited = false
    p1.empowerMaid = {}
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 55
    -- upvalues: Flamework (copy), AbilityState (copy), SyncEventPriority (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), NazarKitBalance (copy), HalloweenKit (copy), getItemMeta (copy), default (copy), StatusEffectType (copy)
    ClientSyncEvents.StatusEffectAdded:connect(function(p4) -- line: 56
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), Players (copy), StatusEffectType (copy)
        if p4.entityInstance == Players.LocalPlayer.Character and p4.statusEffect == StatusEffectType.NAZAR_HALLOWEEN_KNOCKBACK_STRIKE then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.DISABLED)
            p3.isStatusEffectActive = true
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 62
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), Players (copy), StatusEffectType (copy)
        if p5.entityInstance == Players.LocalPlayer.Character and p5.statusEffect == StatusEffectType.NAZAR_HALLOWEEN_KNOCKBACK_STRIKE then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.READY)
            p3.isStatusEffectActive = false
        end
    end)
    default.Client:Get("HalloweenSetKit"):Connect(function(p6) -- line: 68
        -- upvalues: p3 (copy), HalloweenKit (copy)
        if p3.inited or p6.kit ~= HalloweenKit.NAZAR then
            return
        end

        p3:mountLifeForceUi()
        p3:mountAbility()
        p3.inited = true
    end)
    ClientSyncEvents.ProjectileLaunched:setPriority(SyncEventPriority.HIGH):connect(function(p7) -- line: 77
        -- upvalues: p3 (copy), NazarKitBalance (copy)
        if not p7:isLocalShooter() or NazarKitBalance.HEALTH_TAKEN_BY_PROJECTILE[p7.projectileType] == nil then
            return nil
        end

        if not p3:hasHealthToFireProjectile(p7.projectileType) then
            p7.projectile:Destroy()
            p7:setCancelled(true)
        end
    end)
    ClientSyncEvents.BeginProjectileTargeting:setPriority(SyncEventPriority.HIGH):connect(function(p8) -- line: 92
        -- upvalues: p3 (copy), NazarKitBalance (copy), getItemMeta (copy)
        local projectileSource = getItemMeta(p8.handItem.itemType).projectileSource

        if projectileSource ~= nil then
            projectileSource = projectileSource.projectileType(nil)
        end

        if projectileSource and NazarKitBalance.HEALTH_TAKEN_BY_PROJECTILE[projectileSource] ~= nil then
            if not p3:hasHealthToFireProjectile(projectileSource) then
                p8:setCancelled(true)
            end

            return
        end

        return nil
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p9) -- line: 105
        -- upvalues: p3 (copy), AbilityId (copy)
        if p9:isCancelled() then
            return nil
        end

        if p9.ability == AbilityId.ENABLE_LIFE_FORCE_ATTACK then
            p3:addEmpowerParticles(p9.userCharacter)
        elseif p9.ability == AbilityId.DISABLE_LIFE_FORCE_ATTACK then
            local v3 = p3.empowerMaid[p9.userCharacter]

            if v3 ~= nil then
                v3:DoCleaning()
            end
        end
    end)
end

function self.hasHealthToFireProjectile(_, p11) -- line: 121
    -- upvalues: Players (copy), EntityUtil (copy), NazarKitBalance (copy), ArmorUtil (copy)
    local v4 = NazarKitBalance.HEALTH_TAKEN_BY_PROJECTILE[p11]

    if not v4 then
        return true
    end

    local v5 = ArmorUtil.calculateDamageAfterArmor(Players.LocalPlayer, v4.damage, v4.armorMult)
    local v6 = EntityUtil:getEntity(Players.LocalPlayer)

    if v6 ~= nil then
        v6 = v6:getHealth()
    end

    if v6 == nil then
        v6 = 0
    end

    return v5 < v6
end

function self.addEmpowerParticles(p12, p13) -- line: 139
    -- upvalues: MapUtil (copy), Maid (copy), ReplicatedStorage (copy)
    local Children = ReplicatedStorage.Assets.Effects.Empower:Clone():GetChildren()
    local Children2 = ReplicatedStorage.Assets.Effects.Empower:Clone():GetChildren()
    local v7 = MapUtil.getOrCreate(p12.empowerMaid, p13, Maid.new())

    for v8, v9 in Children do
        local _ = v8 - 1

        v9.Parent = p13.LeftHand
        v7:GiveTask(v9)
    end

    for v10, v11 in Children2 do
        local _ = v10 - 1

        v11.Parent = p13.RightHand
        v7:GiveTask(v11)
    end
end

function self.mountAbility(p14) -- line: 158
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), LifeForceAttr (copy), HalloweenBalanceConfig (copy), GetAttribute (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.DISABLE_LIFE_FORCE_ATTACK)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.ENABLE_LIFE_FORCE_ATTACK, AbilityMeta[AbilityId.ENABLE_LIFE_FORCE_ATTACK].triggerConfig)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.CONSUME_LIFE_FORCE, AbilityMeta[AbilityId.CONSUME_LIFE_FORCE].triggerConfig)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.HALLOWEEN_NAZAR_KNOCKBACK_STRIKE, AbilityMeta[AbilityId.HALLOWEEN_NAZAR_KNOCKBACK_STRIKE].triggerConfig)
    p14.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.HALLOWEEN_NAZAR_KNOCKBACK_STRIKE)
    Players.LocalPlayer:GetAttributeChangedSignal(LifeForceAttr.Name):Connect(function() -- line: 164
        -- upvalues: p14 (copy), Flamework (copy), AbilityState (copy), Players (copy), LifeForceAttr (copy), HalloweenBalanceConfig (copy), GetAttribute (copy)
        local v12 = GetAttribute(Players.LocalPlayer, LifeForceAttr)

        if v12 == nil then
            v12 = 0
        end

        if v12 < HalloweenBalanceConfig.NAZAR_KNOCKBACK_STRIKE_LIFE_FORCE_COST and not p14.isStatusEffectActive then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p14.enabledAbility, AbilityState.DISABLED)
        elseif HalloweenBalanceConfig.NAZAR_KNOCKBACK_STRIKE_LIFE_FORCE_COST <= v12 and not p14.isStatusEffectActive then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p14.enabledAbility, AbilityState.READY)
        end
    end)
end

function self.mountLifeForceUi(p15) -- line: 177
    -- upvalues: Flamework (copy), src (copy), LifeForceUi (copy)
    p15.lifeForceUiMaid:DoCleaning()
    p15.lifeForceUiMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        [p15.lifeForceUiKey] = src.createElement(LifeForceUi)
    })))
end

KnitClient.CreateController(self.new())

return nil
