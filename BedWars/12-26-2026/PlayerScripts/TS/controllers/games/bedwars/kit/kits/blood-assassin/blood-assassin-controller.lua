-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, UILayers, WatchPlayerCharacter = out.AudioManager, out.UILayers, out.WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ContractChangeReason = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "blood-assassin", "blood-assassin-util").ContractChangeReason
local BloodUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "blood-assassin", "blood-upgrade").BloodUpgrade
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local ContractSelectApp = RuntimeLib.import(script, script.Parent, "ui", "contract-select-app").ContractSelectApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "BloodAssassinController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.BLOOD_ASSASSIN)
    p1.Name = "BloodAssassinController"
    p1.activeContractMaid = Maid.new()
    p1.bleedingInstances = {}
    p1.thrillOfHuntActive = false
end

function self.onKitLocalActivated(p2, p3) -- line: 50
    -- upvalues: Flamework (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), ClientStore (copy), ContractChangeReason (copy), BloodUpgrade (copy), default (copy), GameSound (copy), StatusEffectType (copy)
    p3:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p4) -- line: 51
        -- upvalues: p2 (copy), Players (copy), ClientStore (copy), BloodUpgrade (copy), StatusEffectType (copy)
        if p4.statusEffect == StatusEffectType.BLEED and p4.entityInstance:GetAttribute("BleedSource") == Players.LocalPlayer.UserId then
            local v3 = ClientStore:getState().Kit.bloodUpgrades[BloodUpgrade.THRILL_OF_THE_HUNT]

            if v3 ~= 0 and v3 == v3 and v3 then
                p2.bleedingInstances[p4.entityInstance] = true

                return
            end
        end

        return nil
    end))
    p3:GiveTask(ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 68
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p5.statusEffect == StatusEffectType.BLEED then
            p2.bleedingInstances[p5.entityInstance] = nil
        end
    end))
    p3:GiveTask((default.Client:Get("BloodAssassinUpdateUpgrades"):Connect(function(p6) -- line: 75
        -- upvalues: p2 (copy), KnitClient (copy), Maid (copy), Players (copy), ClientStore (copy), BloodUpgrade (copy)
        ClientStore:dispatch({
            type = "SetBloodUpgrades",
            upgrades = p6.upgrades
        })

        local v4 = p6.upgrades[BloodUpgrade.THRILL_OF_THE_HUNT]

        if v4 ~= 0 and v4 == v4 then
            v4 = v4 and not p2.thrillOfHuntActive
        end

        if v4 == 0 or v4 ~= v4 or not v4 then
            return
        end

        p2.thrillOfHuntActive = true

        local v5

        while true do
            local v6 = task.wait(0.05)

            if v6 == 0 or v6 ~= v6 or not v6 then
                break
            end

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.CFrame
                end
            end

            if Character then
                local v7 = false

                for v9 in p2.bleedingInstances do
                    local PrimaryPart = v9.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position
                    end

                    if PrimaryPart then
                        v7 = v7 or Character.LookVector:Dot((PrimaryPart - Character.Position).Unit) > 0.7071067811865476

                        if v7 then
                            break
                        end
                    end
                end

                if not v7 or v5 then
                    if v5 ~= nil then
                        v5:DoCleaning()
                    end

                    v5 = nil
                else
                    v5 = Maid.new()
                    v5:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                        moveSpeedMultiplier = 1.15
                    }))
                end
            else
                if v5 ~= nil then
                    v5:DoCleaning()
                end

                v5 = nil
            end
        end
    end)))
    p3:GiveTask((default.Client:Get("BloodAssassinUpdateAvailableContracts"):Connect(function(p7) -- line: 147
        -- upvalues: Flamework (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
        if #p7.contracts > 0 then
            AudioManager:playAudio(GameSound.SHIELD_BLOCKED)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                message = "New contracts are available"
            })
        end

        ClientStore:dispatch({
            type = "SetAvailableContracts",
            contracts = p7.contracts
        })
    end)))
    p3:GiveTask((default.Client:Get("BloodAssassinSetActiveContract"):Connect(function(p8) -- line: 160
        -- upvalues: p2 (copy), AudioManager (copy), ContractChangeReason (copy), GameSound (copy)
        if p8.activeContract then
            AudioManager:playAudio(GameSound.CAITLYN_CONTRACT_ACCEPT)
        end

        if p8.changeReason == ContractChangeReason.CONTRACT_SUCCESS then
            AudioManager:playAudio(GameSound.CAITLYN_CONTRACT_FINISH, {
                volumeMultiplier = 0.4
            })
        end

        p2:updateActiveContract(p8.activeContract, false)
    end)))
end

function self.onKitLocalDeactivated(_) -- line: 173
end

function self.onKitReplicationActivated(_, p11) -- line: 175
    -- upvalues: ReplicatedStorage (copy), EntityDamageEventZap (copy), DamageType (copy), EffectUtil (copy)
    local v11 = EntityDamageEventZap.On(function(p12, _, p14, _, _, _, _, _, _, _, _, _, _, _) -- line: 176
        -- upvalues: ReplicatedStorage (copy), DamageType (copy), EffectUtil (copy)
        if p14 ~= DamageType.BLEED then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.BloodAssassinDecay:Clone()

        clone.Parent = p12.PrimaryPart
        EffectUtil:playEffects({
            clone
        }, p12, {
            destroyAfterSec = 2
        })
    end)

    p11:GiveTask(function() -- line: 185
        -- upvalues: v11 (copy)
        v11()
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 189
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 191
end

function self.onAbilityUsed(_, p31, p32) -- line: 193
    -- upvalues: Flamework (copy), UILayers (copy), Players (copy), AbilityId (copy), ContractSelectApp (copy)
    if p31 ~= Players.LocalPlayer.Character or p32.ability ~= AbilityId.BLOOD_ASSASSIN_MENU then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "ContractSelect",
        app = ContractSelectApp,
        layer = UILayers.MAIN
    }, {
        AppId = "ContractSelect"
    })
end

function self.updateActiveContract(p33, p34, p35) -- line: 208
    -- upvalues: WatchPlayerCharacter (copy), make (copy), Workspace (copy), ClientStore (copy), default (copy)
    p33.activeContractMaid:DoCleaning()

    if p35 then
        default.Client:Get("BloodAssassinSelectContract"):SendToServer({
            contractId = if p34 == nil then p34 else p34.id
        })
    end

    local v12

    if p34 then
        local activationTime = p34.activationTime

        if activationTime == 0 or activationTime ~= activationTime then
            activationTime = false
        end

        v12 = not activationTime
    else
        v12 = p34
    end

    if v12 then
        p34.activationTime = Workspace:GetServerTimeNow()
    end

    ClientStore:dispatch({
        type = "SetActiveContract",
        activeContract = p34
    })

    if not p34 then
        return
    end

    p33.activeContractMaid:GiveTask(WatchPlayerCharacter(p34.target, function(p36) -- line: 234
        -- upvalues: p33 (copy), make (copy)
        local v13 = make("Highlight", {
            FillTransparency = 0.7,
            OutlineTransparency = 0.2,
            FillColor = Color3.fromRGB(255, 29, 0),
            OutlineColor = Color3.fromRGB(243, 128, 108),
            Parent = p36
        })

        p33.activeContractMaid:GiveTask(v13)
    end))
end

KnitClient.CreateController(self.new())

return nil
