-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager, WatchCharacter = out.AudioCategory, out.RandomUtil, out.AudioManager, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, StarterPlayer, Workspace = services.Players, services.RunService, services.StarterPlayer, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local DasherKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "dasher", "dasher-kit").DasherKit
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes")
local GetAttribute, GetAttributeChangedSignal, SetAttribute = v1.GetAttribute, v1.GetAttributeChangedSignal, v1.SetAttribute
local DasherProgressBar = RuntimeLib.import(script, script.Parent, "dasher-progress-bar").DasherProgressBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "DaoController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "DaoController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 56
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.DAO_CHARGE,
            AnimationType.DAO_DASH
        }
    })
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 61
        -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AbilityId (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        if p3.ability ~= AbilityId.DASH or p3:isCancelled() or not p3.userCharacter.PrimaryPart then
            return nil
        end

        local DAO_DASH = GameSound.DAO_DASH
        local v4 = KnitClient.Controllers.KitController:getKitSkin(p3.userCharacter)
        local v6
        local v5 = DAO_DASH

        if v4 then
            local yuzi = BedwarsKitSkinMeta[v4].yuzi

            if yuzi ~= nil then
                yuzi = yuzi.dashSound
            end

            if yuzi and #yuzi > 0 then
                v5 = RandomUtil.fromList(unpack(yuzi))
            end

            local yuzi2 = BedwarsKitSkinMeta[v4].yuzi

            if yuzi2 ~= nil then
                yuzi2 = yuzi2.soundVolume
            end

            v6 = yuzi2 ~= 0 and yuzi2 == yuzi2 and yuzi2 or 1
        else
            v6 = 1
        end

        AudioManager:playAudio(v5, {
            parent = if p3.userCharacter == Players.LocalPlayer.Character then nil else p3.userCharacter.PrimaryPart,
            volumeMultiplier = v6,
            category = AudioCategory.EFFECTS
        })
    end)
end

function self.onEnable(p4, p5) -- line: 99
    -- upvalues: Flamework (copy), WatchCharacter (copy), default (copy), Maid (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), CooldownId (copy), EntityUtil (copy), DasherKit (copy), GetAttribute (copy), GetAttributeChangedSignal (copy), SetAttribute (copy)
    local v7 = false

    p4:setupDestroyableYield(function() -- line: 101
        -- upvalues: Flamework (copy), AbilityId (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.DASH, nil):expect()
    end)
    p4.maid:GiveTask(ClientSyncEvents.SwordSwingDown:connect(function() -- line: 104
        -- upvalues: v7 (ref)
        v7 = true
    end))
    p4.maid:GiveTask(ClientSyncEvents.SwordSwingUp:connect(function() -- line: 107
        -- upvalues: v7 (ref)
        v7 = false
    end))
    p4.maid:GiveTask(WatchCharacter(function(p6, p7, p8) -- line: 110
        -- upvalues: p4 (copy), Flamework (copy), Maid (copy), Players (copy), Workspace (copy), CooldownId (copy), DasherKit (copy), GetAttributeChangedSignal (copy)
        if p6 ~= Players.LocalPlayer then
            return nil
        end

        p8:GiveTask(GetAttributeChangedSignal(p7, DasherKit.canDashAttribute, function(p9) -- line: 114
            -- upvalues: p4 (copy), Flamework (copy), Maid (copy), Workspace (copy), CooldownId (copy)
            if p9 == nil then
                return nil
            end

            local v8 = p9 - Workspace:GetServerTimeNow()

            if p4.cooldownMaid then
                p4.cooldownMaid:DoCleaning()
            end

            p4.cooldownMaid = Maid.new()
            p4.cooldownMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.DASHER_ABILITY))
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.DASHER_ABILITY, v8, {
                cooldownBar = {
                    color = Color3.fromRGB(166, 38, 38)
                }
            })
            p4.cooldownMaid:GiveTask(function() -- line: 129
                -- upvalues: Flamework (copy), CooldownId (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):removeCooldown(CooldownId.DASHER_ABILITY)
            end)
            task.delay(v8, function() -- line: 132
                -- upvalues: p4 (copy)
                if p4.cooldownMaid then
                    p4.cooldownMaid:DoCleaning()
                    p4.cooldownMaid = nil
                end
            end)
        end))
        p8:GiveTask(function() -- line: 139
            -- upvalues: p4 (copy)
            local cooldownMaid = p4.cooldownMaid

            if cooldownMaid ~= nil then
                cooldownMaid:DoCleaning()
            end
        end)
    end))
    p4.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 146
        -- upvalues: p4 (copy), p5 (copy), v7 (ref), Flamework (copy), default (copy), Players (copy), Workspace (copy), AbilityId (copy), EntityUtil (copy), DasherKit (copy), GetAttribute (copy), SetAttribute (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil and Character.PrimaryPart then
            local v9 = EntityUtil:getEntity(Character)

            if v9 ~= nil and v9:isAlive() ~= false then
                local v10 = GetAttribute(Character, DasherKit.canDashAttribute)

                if v10 == nil then
                    v10 = 0
                end

                local v11 = v7
                local v12

                if v11 then
                    local beginChargeTime = p4.beginChargeTime

                    if beginChargeTime == 0 or beginChargeTime ~= beginChargeTime then
                        beginChargeTime = false
                    end

                    local v13 = not beginChargeTime

                    v12 = v13 and v10 ~= nil and v10 < Workspace:GetServerTimeNow()
                else
                    v12 = v11
                end

                if v12 and Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):canUseAbility(AbilityId.DASH, {
                    disableBlockedAbilityAlert = true
                }) then
                    p4.beginChargeTime = time()
                end

                local beginChargeTime = p4.beginChargeTime
                local v14
                local v15 = beginChargeTime

                if beginChargeTime == 0 then
                elseif beginChargeTime == beginChargeTime and beginChargeTime then
                    v14 = time() - p4.beginChargeTime > DasherKit.CHARGE_TIME_BEFORE_CHARGING_STATE and not p4.chargingMaid
                    v15 = v14
                end

                if v15 ~= 0 and v15 == v15 and v15 then
                    p4.beginChargeTime = nil
                    p4:enterChargingState()

                    return nil
                end

                if v7 then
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
    p4.maid:GiveTask(function() -- line: 222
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

function self.enterChargingState(p10) -- line: 236
    -- upvalues: KnitClient (copy), KnitClient2 (copy), SyncEventPriority (copy), default (copy), Maid (copy), src2 (copy), Players (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), DasherKit (copy), DasherProgressBar (copy)
    p10.chargingMaid = Maid.new()
    p10.chargingMaid:GiveTask(ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p11) -- line: 238
        p11:setCancelled(true)
    end))

    local v16 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.DAO_CHARGE, {
        looped = true
    })

    KnitClient.Controllers.SwordController:disableHoldAutoSwing()
    Players.LocalPlayer:SetAttribute("IsCasting", true)

    local chargingMaid = p10.chargingMaid

    if chargingMaid ~= nil then
        chargingMaid:GiveTask(function() -- line: 248
            -- upvalues: KnitClient (copy), Players (copy)
            Players.LocalPlayer:SetAttribute("IsCasting", false)
            KnitClient.Controllers.SwordController:enableHoldAutoSwing()
        end)
    end

    local chargingMaid2 = p10.chargingMaid

    if chargingMaid2 ~= nil then
        chargingMaid2:GiveTask(function() -- line: 255
            -- upvalues: v16 (copy)
            if v16 ~= nil then
                v16:Stop()
            end
        end)
    end

    local v17 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v17 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local DasherCharge = src2.mount(src2.createElement("ScreenGui", {}, {
        src2.createElement(DasherProgressBar, {
            chargeTime = DasherKit.CHARGE_TIME
        })
    }), v17, "DasherCharge")
    local chargingMaid3 = p10.chargingMaid

    if chargingMaid3 ~= nil then
        chargingMaid3:GiveTask(function() -- line: 274
            -- upvalues: DasherCharge (copy), src2 (copy)
            src2.unmount(DasherCharge)
        end)
    end

    KnitClient2.Controllers.EmoteController:setCanEmote(false)
    p10.chargingMaid:GiveTask(function() -- line: 279
        -- upvalues: KnitClient2 (copy)
        KnitClient2.Controllers.EmoteController:setCanEmote(true)
    end)
    KnitClient.Controllers.YuziSkinController:windUpMotor(Players.LocalPlayer.Character)
end

function self.dashForward(_, p13) -- line: 284
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), StarterPlayer (copy), AnimationType (copy), GameAnimationUtil (copy), DasherKit (copy), GameSound (copy)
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

    local DASH_IMPULSE = DasherKit.DASH_IMPULSE

    HumanoidRootPart:ApplyImpulse(Unit * Vector3.new(1, 0, 1) * PrimaryPart * DASH_IMPULSE)
    KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
    AudioManager:playAudio(GameSound.DAO_SLASH, {
        category = AudioCategory.EFFECTS
    })

    local v18 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.DAO_DASH)

    if v18 ~= nil then
        v18:AdjustSpeed(2.5)
    end
end

function self.onDisable(p14) -- line: 320
    p14.maid:DoCleaning()
end

function self.isRelevantItem(_, p16) -- line: 323
    -- upvalues: getItemMeta (copy)
    local sword = getItemMeta(p16.itemType).sword

    if sword ~= nil then
        sword = sword.daoDash
    end

    return sword == true
end

KnitClient.CreateController(self.new())

return nil
