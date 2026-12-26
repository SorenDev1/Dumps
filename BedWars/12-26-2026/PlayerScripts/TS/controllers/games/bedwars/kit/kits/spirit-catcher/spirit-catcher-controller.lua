-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, DeviceUtil = out.AbilityState, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-catcher", "spirit-catcher-balance")
local SpiritCatcherAttributes, SpiritCatcherBalance = v1.SpiritCatcherAttributes, v1.SpiritCatcherBalance
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local SpiritLanternStock = RuntimeLib.import(script, script.Parent, "ui", "spirit-lantern-stock").SpiritLanternStock
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "SpiritCatcherController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SPIRIT_CATCHER, {
        sounds = {
            GameSound.SPIRIT_TRIGGERED,
            GameSound.SPIRIT_EXPLODE,
            GameSound.SIREN_SPIRIT_TRIGGERED,
            GameSound.SIREN_SPIRIT_EXPLODE,
            GameSound.FALLEN_ANGEL_SPIRIT_TRIGGERED,
            GameSound.FALLEN_ANGEL_SPIRIT_EXPLODE,
            GameSound.SPIRITORB_ABSORB_1
        }
    })
    p1.Name = "SpiritCatcherController"
    p1.activationId = 0
    p1.active = false
end

function self.onKitLocalActivated(p2, p3) -- line: 45
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient (copy), SyncEventPriority (copy), src (copy), ClientSyncEvents (copy), ItemType (copy), SpiritLanternStock (copy)
    p2.active = true
    p2.activationId += 1

    local activationId = p2.activationId

    p3:GiveTask(function() -- line: 49
        -- upvalues: p2 (copy)
        p2.active = false

        return p2.active
    end)
    p3:GiveTask(ClientSyncEvents.BeginProjectileTargeting:connect(function(p4) -- line: 53
        -- upvalues: p2 (copy), ItemType (copy)
        if p4.handItem.itemType == ItemType.SPIRIT_LANTERN and not p2:canThrowSpirit() then
            p4:setCancelled(true)
        end
    end))
    p3:GiveTask(ClientSyncEvents.StartLaunchProjectile:setPriority(SyncEventPriority.LOWEST):connect(function(p5) -- line: 58
        -- upvalues: p2 (copy)
        if p5.projectileType == "lantern_spirit" and not p2:canThrowSpirit() then
            p5:setCancelled(true)
        end
    end))
    task.spawn(function() -- line: 63
        -- upvalues: p2 (copy), p3 (copy), activationId (copy), Flamework (copy), DeviceUtil (copy), KnitClient (copy), src (copy), SpiritLanternStock (copy)
        if not (DeviceUtil.isMobileControls() or DeviceUtil.isGamepadControls()) then
            local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController")

            if not v5.actionBarRef:getValue() then
                v5.actionBarMounted:Wait()
            end

            local v6 = v5.actionBarRef:getValue()

            if v6 ~= nil then
                v6 = v6:WaitForChild("AbilityButtons", 30)
            end

            if not (if v6 == nil then v6 else v6:IsA("Frame")) or not p2.active or p2.activationId ~= activationId then
                return nil
            end

            local v7 = src.mount(src.createElement(SpiritLanternStock, {
                InAbilityBar = true
            }), v6)

            if not p2.active or p2.activationId ~= activationId then
                src.unmount(v7)
            else
                p3:GiveTask(function() -- line: 95
                    -- upvalues: v7 (copy), src (copy)
                    return src.unmount(v7)
                end)
            end
        else
            local v8 = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(SpiritLanternStock))

            if p2.active and p2.activationId == activationId then
                p3:GiveTask(function() -- line: 95
                    -- upvalues: src (copy), v8 (copy)
                    return src.unmount(v8)
                end)
            else
                src.unmount(v8)
            end
        end
    end)
end

function self.onInnateAbilityEnabled(_, p7, _) -- line: 101
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), RunService (copy), AbilityId (copy), SpiritCatcherAttributes (copy)
    if p7.abilityId ~= AbilityId.SPIRIT_CATCHER_RECALL then
        return nil
    end

    local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local v10 = v9:getEnabledAbility(p7.abilityId)

    if not v10 then
        return nil
    end

    local function v11() -- line: 110
        -- upvalues: v9 (copy), v10 (copy), Flamework (copy), AbilityState (copy), Players (copy), SpiritCatcherAttributes (copy)
        local Attribute = Players.LocalPlayer:GetAttribute(SpiritCatcherAttributes.ActiveSpirits)
        local cooldown = v10.abilityMeta.cooldown

        v9:setAbilityState(v10, if type(Attribute) ~= "number" or Attribute <= 0 then AbilityState.DISABLED elseif not (cooldown and Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(cooldown.id)) then AbilityState.READY else AbilityState.ON_COOLDOWN)
    end

    v10.maid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(SpiritCatcherAttributes.ActiveSpirits):Connect(v11))

    local n1 = 0

    v10.maid:GiveTask(RunService.Heartbeat:Connect(function(p9) -- line: 118
        -- upvalues: v11 (copy), n1 (ref)
        n1 += p9

        if n1 < 0.1 then
            return nil
        end

        n1 = 0
        v11()
    end))
    v11()
end

function self.canThrowSpirit(_) -- line: 128
    -- upvalues: Players (copy), SpiritCatcherAttributes (copy), SpiritCatcherBalance (copy)
    local Attribute = Players.LocalPlayer:GetAttribute(SpiritCatcherAttributes.Charges)
    local Attribute2 = Players.LocalPlayer:GetAttribute(SpiritCatcherAttributes.ActiveSpirits)

    if type(Attribute) == "number" and Attribute > 0 then
        return type(Attribute2) ~= "number" or Attribute2 < SpiritCatcherBalance.MaxDeployedUnits
    end

    return false
end

function self.onKitLocalDeactivated(_) -- line: 133
end

function self.onKitReplicationActivated(_, _) -- line: 135
end

function self.onKitReplicationDeactivated(_) -- line: 137
end

function self.onAbilityUsed(_, _, _) -- line: 139
end

KnitClient.CreateController(self.new())

return nil
