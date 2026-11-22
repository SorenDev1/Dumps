-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local NazarKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "nazar", "nazar-kit-balance").NazarKitBalance
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ArmorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "armor-util").ArmorUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "NazarController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: BedwarsKit (copy), BedwarsImageId (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.NAZAR, {
        sounds = {
            GameSound.CONSUME_ACTIVATE,
            GameSound.EMPOWER_ENABLE,
            GameSound.EMPOWER_DISABLE
        },
        imageIds = {
            BedwarsImageId.CONSUME_ICON,
            BedwarsImageId.EMPOWER_ENABLE_ICON,
            BedwarsImageId.EMPOWER_DISABLE_ICON
        }
    })
    p1.Name = "NazarController"
    p1.empowerMaid = {}
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 49
    -- upvalues: Flamework (copy), WatchCharacter (copy), KnitClient (copy), SyncEventPriority (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), NazarKitBalance (copy), getItemMeta (copy), MatchState (copy)
    p4:GiveTask(ClientSyncEvents.ProjectileLaunched:setPriority(SyncEventPriority.HIGH):connect(function(p5) -- line: 50
        -- upvalues: p3 (copy), NazarKitBalance (copy)
        if not p5:isLocalShooter() or NazarKitBalance.HEALTH_TAKEN_BY_PROJECTILE[p5.projectileType] == nil then
            return nil
        end

        if not p3:hasHealthToFireProjectile(p5.projectileType) then
            p5.projectile:Destroy()
            p5:setCancelled(true)
        end
    end))
    p4:GiveTask(ClientSyncEvents.BeginProjectileTargeting:setPriority(SyncEventPriority.HIGH):connect(function(p6) -- line: 65
        -- upvalues: p3 (copy), NazarKitBalance (copy), getItemMeta (copy)
        local projectileSource = getItemMeta(p6.handItem.itemType).projectileSource

        if projectileSource ~= nil then
            projectileSource = projectileSource.projectileType(nil)
        end

        if projectileSource and NazarKitBalance.HEALTH_TAKEN_BY_PROJECTILE[projectileSource] ~= nil then
            if not p3:hasHealthToFireProjectile(projectileSource) then
                p6:setCancelled(true)
            end

            return
        end

        return nil
    end))
    p4:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p7) -- line: 78
        -- upvalues: p3 (copy), p4 (copy), Flamework (copy), WatchCharacter (copy), KnitClient (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), MatchState (copy)
        if p7.matchState == MatchState.RUNNING then
            task.delay(0.5, function() -- line: 80
                -- upvalues: p3 (copy), p4 (copy), Flamework (copy), WatchCharacter (copy), KnitClient (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), MatchState (copy)
                p4:GiveTask(WatchCharacter(function(p8) -- line: 81
                    -- upvalues: p3 (copy), Flamework (copy), KnitClient (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), MatchState (copy)
                    if not (p8 == Players.LocalPlayer and KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING) or Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbilities()[AbilityId.ENABLE_LIFE_FORCE_ATTACK] ~= nil then
                        return
                    end

                    p3.logger:Debug("Resetting player abilities.")
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.DISABLE_LIFE_FORCE_ATTACK)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.ENABLE_LIFE_FORCE_ATTACK, AbilityMeta[AbilityId.ENABLE_LIFE_FORCE_ATTACK].triggerConfig)
                end))
            end)
        end
    end))
end

function self.onKitLocalDeactivated(_) -- line: 98
end

function self.onKitReplicationActivated(p10, p11) -- line: 100
    -- upvalues: ClientSyncEvents (copy), AbilityId (copy)
    p11:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p12) -- line: 101
        -- upvalues: p10 (copy), AbilityId (copy)
        if p12:isCancelled() then
            return nil
        end

        if p12.ability == AbilityId.ENABLE_LIFE_FORCE_ATTACK then
            p10:addEmpowerParticles(p12.userCharacter)
        elseif p12.ability == AbilityId.DISABLE_LIFE_FORCE_ATTACK then
            local v5 = p10.empowerMaid[p12.userCharacter]

            if v5 ~= nil then
                v5:DoCleaning()
            end
        end
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 117
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 119
end

function self.onAbilityUsed(_, _, _) -- line: 121
end

function self.hasHealthToFireProjectile(_, p21) -- line: 123
    -- upvalues: Players (copy), EntityUtil (copy), NazarKitBalance (copy), ArmorUtil (copy)
    local v6 = NazarKitBalance.HEALTH_TAKEN_BY_PROJECTILE[p21]

    if not v6 then
        return true
    end

    local v7 = ArmorUtil.calculateDamageAfterArmor(Players.LocalPlayer, v6.damage, v6.armorMult)
    local v8 = EntityUtil:getEntity(Players.LocalPlayer)

    if v8 ~= nil then
        v8 = v8:getHealth()
    end

    if v8 == nil then
        v8 = 0
    end

    return v7 < v8
end

function self.addEmpowerParticles(p22, p23) -- line: 141
    -- upvalues: MapUtil (copy), Maid (copy), ReplicatedStorage (copy)
    local Children = ReplicatedStorage.Assets.Effects.Empower:Clone():GetChildren()
    local Children2 = ReplicatedStorage.Assets.Effects.Empower:Clone():GetChildren()
    local v9 = MapUtil.getOrCreate(p22.empowerMaid, p23, Maid.new())

    for v10, v11 in Children do
        local _ = v10 - 1

        v11.Parent = p23.LeftHand
        v9:GiveTask(v11)
    end

    for v12, v13 in Children2 do
        local _ = v12 - 1

        v13.Parent = p23.RightHand
        v9:GiveTask(v13)
    end
end

KnitClient.CreateController(self.new())

return nil
