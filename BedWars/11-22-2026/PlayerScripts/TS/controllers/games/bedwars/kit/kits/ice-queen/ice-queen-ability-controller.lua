-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, WatchCollectionTag = out.AbilityState, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "IceQueenAbilityController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.ICE_QUEEN)
    p1.Name = "IceQueenAbilityController"
    p1.frozenTargets = {}
end

function self.onKitLocalActivated(p2, p3) -- line: 36
    -- upvalues: Flamework (copy), AbilityState (copy), WatchCollectionTag (copy), AbilityId (copy), AbilityMeta (copy)
    p3:GiveTask(WatchCollectionTag("entity", function(p4) -- line: 37
        -- upvalues: p2 (copy)
        p4:GetAttributeChangedSignal("IceQueenStacks"):Connect(function() -- line: 38
            -- upvalues: p4 (copy), p2 (copy)
            local IceQueenStacks = p4:GetAttribute("IceQueenStacks")

            if IceQueenStacks == nil or IceQueenStacks == 0 then
                p2.frozenTargets[p4] = nil
            else
                p2.frozenTargets[p4] = true
            end
        end)
    end))

    local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local ICE_QUEEN = AbilityId.ICE_QUEEN
    local t4 = {}

    for v4, v5 in AbilityMeta[AbilityId.ICE_QUEEN].triggerConfig do
        t4[v4] = v5
    end

    v3:enableAbility(ICE_QUEEN, t4):expect()
    p2.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.ICE_QUEEN)

    if not p2:shouldEnableAbility() and p2.enabledAbility then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.enabledAbility, AbilityState.DISABLED)
    end

    task.defer(function() -- line: 62
        -- upvalues: p2 (copy)
        while true do
            local v6 = task.wait(0.5)

            if v6 == 0 or v6 ~= v6 or not v6 or not p2.enabledAbility then
                break
            end

            if p2:shouldEnableAbility() then
                p2:enableAbility()
            else
                p2:disableAbility()
            end
        end
    end)
end

function self.onAbilityUsed(_, _, p7) -- line: 79
    -- upvalues: Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p7.userCharacter == Players.LocalPlayer.Character and p7.ability == AbilityId.ICE_QUEEN then
        GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.NECROMANCER_SUMMON)
    end
end

function self.onKitLocalDeactivated(_) -- line: 84
end

function self.onKitReplicationActivated(_, _) -- line: 86
end

function self.onKitReplicationDeactivated(_) -- line: 88
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 90
end

function self.shouldEnableAbility(p15) -- line: 92
    return #p15:getNearbyTargets() ~= 0
end

function self.enableAbility(p16) -- line: 98
    -- upvalues: Flamework (copy), AbilityState (copy), CooldownId (copy)
    if not p16.enabledAbility then
        return nil
    end

    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.ICE_QUEEN) <= 0 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p16.enabledAbility, AbilityState.READY)
    else
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p16.enabledAbility, AbilityState.ON_COOLDOWN)
    end
end

function self.disableAbility(p17) -- line: 109
    -- upvalues: Flamework (copy), AbilityState (copy)
    if not p17.enabledAbility then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p17.enabledAbility, AbilityState.DISABLED)
end

function self.getNearbyTargets(p18) -- line: 115
    -- upvalues: Players (copy), EntityUtil (copy)
    local v7 = EntityUtil:getLocalPlayerEntity()
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not v7 or not Character then
        return {}
    end

    local t5 = {}

    for v8 in p18.frozenTargets do
        local PrimaryPart = v8.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if PrimaryPart and not ((PrimaryPart - Character).Magnitude > 30) then
            local v9 = EntityUtil:getEntity(v8)

            if v9 and v7:canAttack(v9) then
                table.insert(t5, v8)
            end
        end
    end

    return t5
end

KnitClient.CreateController(self.new())

return nil
