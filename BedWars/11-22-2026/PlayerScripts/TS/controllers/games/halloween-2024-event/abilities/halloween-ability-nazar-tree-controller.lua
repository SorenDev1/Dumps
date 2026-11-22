-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AbilityState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AbilityState
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local LifeForceAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").LifeForceAttr
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local HalloweenAbilityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-type").HalloweenAbilityType
local HalloweenBalanceConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-balance-config").HalloweenBalanceConfig
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "HalloweenAbilityNazarTreeController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2024_EVENT })
    p1.Name = "HalloweenAbilityNazarTreeController"
    p1.isStatusEffectActive = false
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 40
    -- upvalues: Flamework (copy), AbilityState (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), LifeForceAttr (copy), HalloweenAbilityType (copy), HalloweenBalanceConfig (copy), default (copy), StatusEffectType (copy), GetAttribute (copy)
    default.Client:GetNamespace("Halloween2024Remotes"):Get("GiveSkillUpgrade"):Connect(function(p4) -- line: 41
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), KnitClient (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), HalloweenAbilityType (copy)
        if p4.halloweenAbilityType ~= HalloweenAbilityType.NAZAR_STARTER or p4.player ~= Players.LocalPlayer then
            return
        end

        KnitClient.Controllers.LifeForceUiController:mountLifeForceUi()
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.CONSUME_LIFE_FORCE)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.ENABLE_LIFE_FORCE_ATTACK)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.HALLOWEEN_NAZAR_KNOCKBACK_STRIKE, AbilityMeta[AbilityId.HALLOWEEN_NAZAR_KNOCKBACK_STRIKE].triggerConfig)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.ENABLE_LIFE_FORCE_ATTACK, AbilityMeta[AbilityId.ENABLE_LIFE_FORCE_ATTACK].triggerConfig)
        p3.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.HALLOWEEN_NAZAR_KNOCKBACK_STRIKE)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.DISABLED)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p5) -- line: 55
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), Players (copy), StatusEffectType (copy)
        if p5.entityInstance == Players.LocalPlayer.Character and p5.statusEffect == StatusEffectType.NAZAR_HALLOWEEN_KNOCKBACK_STRIKE then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.DISABLED)
            p3.isStatusEffectActive = true
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p6) -- line: 61
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), Players (copy), StatusEffectType (copy)
        if p6.entityInstance == Players.LocalPlayer.Character and p6.statusEffect == StatusEffectType.NAZAR_HALLOWEEN_KNOCKBACK_STRIKE then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.READY)
            p3.isStatusEffectActive = false
        end
    end)
    Players.LocalPlayer:GetAttributeChangedSignal(LifeForceAttr.Name):Connect(function() -- line: 67
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), Players (copy), LifeForceAttr (copy), HalloweenBalanceConfig (copy), GetAttribute (copy)
        local v3 = GetAttribute(Players.LocalPlayer, LifeForceAttr)

        if v3 == nil then
            v3 = 0
        end

        if v3 < HalloweenBalanceConfig.NAZAR_KNOCKBACK_STRIKE_LIFE_FORCE_COST and not p3.isStatusEffectActive then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.DISABLED)
        elseif HalloweenBalanceConfig.NAZAR_KNOCKBACK_STRIKE_LIFE_FORCE_COST <= v3 and not p3.isStatusEffectActive then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.READY)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
