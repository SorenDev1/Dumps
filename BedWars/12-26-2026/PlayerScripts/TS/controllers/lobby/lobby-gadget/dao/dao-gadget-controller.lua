-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, WatchCharacter = out.AudioCategory, out.AudioManager, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, StarterPlayer, Workspace = services.Players, services.RunService, services.StarterPlayer, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local DasherProgressBar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "dasher", "dasher-progress-bar").DasherProgressBar
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local DasherKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "dasher", "dasher-kit").DasherKit
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes")
local GetAttribute, GetAttributeChangedSignal, SetAttribute = v1.GetAttribute, v1.GetAttributeChangedSignal, v1.SetAttribute
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "DaoGadgetController"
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
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "DaoGadgetController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 54
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 56
        -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), AbilityId (copy), GameSound (copy)
        if p3.ability ~= AbilityId.DASH or p3:isCancelled() or not p3.userCharacter.PrimaryPart then
            return nil
        end

        AudioManager:playAudio(GameSound.DAO_DASH, {
            volumeMultiplier = 1,
            parent = if p3.userCharacter == Players.LocalPlayer.Character then nil else p3.userCharacter.PrimaryPart,
            category = AudioCategory.COSMETICS
        })
    end)
end

function self.onEnable(p4, p5) -- line: 74
    -- upvalues: Flamework (copy), WatchCharacter (copy), default (copy), Maid (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), CooldownId (copy), EntityUtil (copy), DasherKit (copy), GetAttribute (copy), GetAttributeChangedSignal (copy), SetAttribute (copy)
    local v4 = false

    p4:setupDestroyableYield(function() -- line: 76
        -- upvalues: Flamework (copy), AbilityId (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.DASH, nil):expect()
    end)
    p4.maid:GiveTask(ClientSyncEvents.SwordSwingDown:connect(function() -- line: 79
        -- upvalues: v4 (ref)
        v4 = true
    end))
    p4.maid:GiveTask(ClientSyncEvents.SwordSwingUp:connect(function() -- line: 82
        -- upvalues: v4 (ref)
        v4 = false
    end))
    WatchCharacter(function(p6, p7, p8) -- line: 85
        -- upvalues: p4 (copy), Flamework (copy), Maid (copy), Players (copy), Workspace (copy), CooldownId (copy), DasherKit (copy), GetAttributeChangedSignal (copy)
        if p6 ~= Players.LocalPlayer then
            return nil
        end

        p8:GiveTask(GetAttributeChangedSignal(p7, DasherKit.canDashAttribute, function(p9) -- line: 89
            -- upvalues: p4 (copy), Flamework (copy), Maid (copy), Workspace (copy), CooldownId (copy)
            if p9 == nil then
                return nil
            end

            local v5 = p9 - Workspace:GetServerTimeNow()

            if p4.cooldownMaid then
                p4.cooldownMaid:DoCleaning()
            end

            p4.cooldownMaid = Maid.new()
            p4.cooldownMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.DASHER_ABILITY))
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.DASHER_ABILITY, v5, {
                cooldownBar = {
                    color = Color3.fromRGB(166, 38, 38)
                }
            })
            p4.cooldownMaid:GiveTask(function() -- line: 104
                -- upvalues: Flamework (copy), CooldownId (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):removeCooldown(CooldownId.DASHER_ABILITY)
            end)
            task.delay(v5, function() -- line: 107
                -- upvalues: p4 (copy)
                if p4.cooldownMaid then
                    p4.cooldownMaid:DoCleaning()
                    p4.cooldownMaid = nil
                end
            end)
        end))
        p8:GiveTask(function() -- line: 114
            -- upvalues: p4 (copy)
            local cooldownMaid = p4.cooldownMaid

            if cooldownMaid ~= nil then
                cooldownMaid:DoCleaning()
            end
        end)
    end)
    p4.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 121
        -- upvalues: p4 (copy), p5 (copy), v4 (ref), Flamework (copy), default (copy), Players (copy), Workspace (copy), AbilityId (copy), EntityUtil (copy), DasherKit (copy), GetAttribute (copy), SetAttribute (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil and Character.PrimaryPart then
            local v6 = EntityUtil:getEntity(Character)

            if v6 ~= nil and v6:isAlive() ~= false then
                local v7 = GetAttribute(Character, DasherKit.canDashAttribute)

                if v7 == nil then
                    v7 = 0
                end

                local v8 = v4
                local v9

                if v8 then
                    local beginChargeTime = p4.beginChargeTime

                    if beginChargeTime == 0 or beginChargeTime ~= beginChargeTime then
                        beginChargeTime = false
                    end

                    local v10 = not beginChargeTime

                    v9 = v10 and v7 ~= nil and v7 < Workspace:GetServerTimeNow()
                else
                    v9 = v8
                end

                if v9 and Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):canUseAbility(AbilityId.DASH, {
                    disableBlockedAbilityAlert = true
                }) then
                    p4.beginChargeTime = time()
                end

                local beginChargeTime = p4.beginChargeTime
                local v11
                local v12 = beginChargeTime

                if beginChargeTime == 0 then
                elseif beginChargeTime == beginChargeTime and beginChargeTime then
                    v11 = time() - p4.beginChargeTime > DasherKit.CHARGE_TIME_BEFORE_CHARGING_STATE and not p4.chargingMaid
                    v12 = v11
                end

                if v12 ~= 0 and v12 == v12 and v12 then
                    p4.beginChargeTime = nil
                    p4:enterChargingState()

                    return nil
                end

                if v4 then
                    return
                end

                local chargingMaid = p4.chargingMaid

                if chargingMaid ~= nil then
                    chargingMaid:DoCleaning()
                end

                p4.chargingMaid = nil

                local beginChargeTime2 = p4.beginChargeTime

                if beginChargeTime2 ~= 0 and beginChargeTime2 == beginChargeTime2 then
                    beginChargeTime2 = beginChargeTime2 and time() - p4.beginChargeTime >= DasherKit.CHARGE_TIME
                end

                if beginChargeTime2 ~= 0 and beginChargeTime2 == beginChargeTime2 and beginChargeTime2 then
                    local LookVector = Workspace.CurrentCamera.CFrame.LookVector

                    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):canUseAbility(AbilityId.DASH) then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.DASH, nil, {
                            direction = LookVector,
                            origin = Character.PrimaryPart.Position,
                            weapon = p5.itemType
                        })
                        p4:dashForward(LookVector)
                        SetAttribute(Character, DasherKit.canDashAttribute, Workspace:GetServerTimeNow() + 500)
                    end
                end

                p4.beginChargeTime = nil

                return nil
            end

            p4.beginChargeTime = nil

            local chargingMaid = p4.chargingMaid

            if chargingMaid ~= nil then
                chargingMaid:DoCleaning()
            end

            p4.chargingMaid = nil
            default.Debug("Removed")
        end

        return nil
    end))
    p4.maid:GiveTask(function() -- line: 197
        -- upvalues: p4 (copy)
        local chargingMaid = p4.chargingMaid

        if chargingMaid ~= nil then
            chargingMaid:DoCleaning()
        end

        p4.chargingMaid = nil

        local cooldownMaid = p4.cooldownMaid

        if cooldownMaid ~= nil then
            cooldownMaid:DoCleaning()
        end

        p4.cooldownMaid = nil
        p4.beginChargeTime = nil
    end)
end

function self.enterChargingState(p10) -- line: 211
    -- upvalues: KnitClient (copy), KnitClient2 (copy), SyncEventPriority (copy), default (copy), Maid (copy), src2 (copy), Players (copy), ClientSyncEvents (copy), DasherProgressBar (copy), AnimationType (copy), GameAnimationUtil (copy), DasherKit (copy)
    p10.chargingMaid = Maid.new()
    p10.chargingMaid:GiveTask(ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p11) -- line: 213
        p11:setCancelled(true)
    end))

    local v13 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.DAO_CHARGE, {
        looped = true
    })

    KnitClient.Controllers.SwordController:disableHoldAutoSwing()
    Players.LocalPlayer:SetAttribute("IsCasting", true)
    p10.chargingMaid:GiveTask(function() -- line: 221
        -- upvalues: KnitClient (copy), Players (copy)
        Players.LocalPlayer:SetAttribute("IsCasting", false)
        KnitClient.Controllers.SwordController:enableHoldAutoSwing()
    end)

    local chargingMaid = p10.chargingMaid

    if chargingMaid ~= nil then
        chargingMaid:GiveTask(function() -- line: 227
            -- upvalues: v13 (copy)
            if v13 ~= nil then
                v13:Stop()
            end
        end)
    end

    local v14 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if v14 then
        local DasherCharge = src2.mount(src2.createElement("ScreenGui", {}, {
            src2.createElement(DasherProgressBar, {
                chargeTime = DasherKit.CHARGE_TIME
            })
        }), v14, "DasherCharge")
        local chargingMaid = p10.chargingMaid

        if chargingMaid ~= nil then
            chargingMaid:GiveTask(function() -- line: 245
                -- upvalues: DasherCharge (copy), src2 (copy)
                src2.unmount(DasherCharge)
            end)
        end
    else
        default.Warn("[DaoGadgetController] Timed out waiting for LocalPlayer.PlayerGui; skipping charge UI")
    end

    KnitClient2.Controllers.EmoteController:setCanEmote(false)
    p10.chargingMaid:GiveTask(function() -- line: 251
        -- upvalues: KnitClient2 (copy)
        KnitClient2.Controllers.EmoteController:setCanEmote(true)
    end)
end

function self.dashForward(_, p13) -- line: 255
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), StarterPlayer (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local Character = Players.LocalPlayer.Character

    if not Character then
        return
    end

    local _CFrame = CFrame
    local HumanoidRootPartPosition, HumanoidRootPartPosition2 = Character.HumanoidRootPart.Position, Character.HumanoidRootPart.Position

    Character.HumanoidRootPart.CFrame = _CFrame.lookAt(HumanoidRootPartPosition, HumanoidRootPartPosition2 + p13 * Vector3.new(1, 0, 1))
    Character.Humanoid.JumpHeight = 0.5
    Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)

    local HumanoidRootPart = Character.HumanoidRootPart
    local Unit = p13.Unit
    local PrimaryPart = Character.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.AssemblyMass
    end

    if PrimaryPart == nil then
        PrimaryPart = 1
    end

    HumanoidRootPart:ApplyImpulse(Unit * Vector3.new(1, 0, 1) * PrimaryPart * 70)
    KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
    AudioManager:playAudio(GameSound.DAO_SLASH, {
        category = AudioCategory.COSMETICS
    })

    local v15 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.DAO_DASH)

    if v15 ~= nil then
        v15:AdjustSpeed(2.5)
    end
end

function self.onDisable(p14) -- line: 290
    p14.maid:DoCleaning()
end

function self.isRelevantItem(_, p16) -- line: 293
    -- upvalues: getItemMeta (copy)
    local sword = getItemMeta(p16.itemType).sword

    if sword ~= nil then
        sword = sword.daoDash
    end

    return sword == true
end

KnitClient.CreateController(self.new())

return nil
