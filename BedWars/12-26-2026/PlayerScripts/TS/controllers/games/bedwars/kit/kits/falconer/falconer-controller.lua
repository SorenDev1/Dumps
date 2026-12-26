-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, AudioCategory, AudioManager, DeviceUtil = out.AbilityState, out.AudioCategory, out.AudioManager, out.DeviceUtil
local MobileTouchType, WatchCollectionTag = out.MobileTouchType, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ContextActionService, Players, ReplicatedStorage = services.CollectionService, services.ContextActionService, services.Players, services.ReplicatedStorage
local RunService, Workspace = services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local AbilityIndicatorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "ability-indicator", "ability-indicator-util").AbilityIndicatorUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "falconer", "falcon-constants")
local FalconState, FALCON_STATE_ATTRIBUTE, MAX_STRIKE_ZONE_DISTANCE, SEND_BIRD_MIN_HEALTH = v1.FalconState, v1.FALCON_STATE_ATTRIBUTE, v1.MAX_STRIKE_ZONE_DISTANCE, v1.SEND_BIRD_MIN_HEALTH
local SEND_BIRD_RANGE = v1.SEND_BIRD_RANGE
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local FalconClient = RuntimeLib.import(script, script.Parent, "falcon-client").FalconClient
local FalconHealthbarAppWrapper = RuntimeLib.import(script, script.Parent, "falcon-healthbar-app").FalconHealthbarAppWrapper
local v2 = Color3.fromRGB(4, 175, 236)
local v3 = Color3.fromRGB(219, 97, 99)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 48
        return "FalconerController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 54
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 58
    -- upvalues: Maid (copy), Workspace (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.FALCONER)
    p1.Name = "FalconerController"
    p1.camera = Workspace.CurrentCamera
    p1.maid = Maid.new()
    p1.indicatorShown = false
    p1.ownerFalconMap = {}
    p1.initializingFalconEntities = {}
    p1.spawnedFalconEntities = {}
end

function self.KnitStart(p2) -- line: 68
    -- upvalues: Workspace (copy), BaseKitController (copy)
    BaseKitController.KnitStart(p2)
    p2.camera = Workspace.CurrentCamera
end

function self.onKitLocalActivated(p3, p4) -- line: 72
    -- upvalues: KnitClient (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), EntityUtil (copy), BedwarsKit (copy), SEND_BIRD_MIN_HEALTH (copy), MatchState (copy), default (copy)
    p4:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p5) -- line: 74
        -- upvalues: KnitClient (copy), Players (copy), AbilityId (copy), EntityUtil (copy), BedwarsKit (copy)
        if p5.ability ~= AbilityId.SEND_FALCON and p5.ability ~= AbilityId.RECALL_FALCON or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.FALCONER) then
            return nil
        end

        local v6 = EntityUtil:getEntity(p5.userCharacter)

        if v6 ~= nil then
            v6 = v6:isAlive()
        end

        if not v6 then
            p5:setCancelled(true)
        end
    end))
    p4:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p6) -- line: 90
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy), MatchState (copy)
        if not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.FALCONER) or p6.matchState ~= MatchState.RUNNING then
            return nil
        end

        p3:disableRecallFalcon(Players.LocalPlayer)
    end))
    default.Client:OnEvent("MonitorFalconHealth", function() -- line: 101
        -- upvalues: p3 (copy), Players (copy), SEND_BIRD_MIN_HEALTH (copy)
        p3:disableSendFalcon(Players.LocalPlayer)

        local connection

        connection = p3.falconInstance:GetAttributeChangedSignal("Health"):Connect(function() -- line: 104
            -- upvalues: connection (ref), p3 (copy), Players (copy), SEND_BIRD_MIN_HEALTH (copy)
            if not p3.falconInstance then
                return nil
            end

            if not (p3.falconInstance:GetAttribute("Health") >= SEND_BIRD_MIN_HEALTH) then
                return
            end

            p3:enableSendFalcon(Players.LocalPlayer)
            connection:Disconnect()
        end)
    end):andThen(function(p7) -- line: 115
        -- upvalues: p4 (copy)
        p4:GiveTask(p7)
    end)
    p3:mountFalconHealthbarGui()
    p3:disableRecallFalcon(Players.LocalPlayer)
end

function self.onKitLocalDeactivated(p8) -- line: 123
    p8:unmountFalconHealthbarGui()
end

function self.onKitReplicationActivated(p9, p10) -- line: 126
    -- upvalues: RuntimeLib (copy), WatchCollectionTag (copy), Maid (copy), CollectionService (copy), Players (copy), FalconState (copy), FALCON_STATE_ATTRIBUTE (copy), default (copy), StatefulEntityTag (copy)
    local v7 = true

    p10:GiveTask(function() -- line: 128
        -- upvalues: v7 (ref)
        v7 = false
    end)
    p10:GiveTask(WatchCollectionTag(StatefulEntityTag.FALCON, function(p11) -- line: 132
        -- upvalues: p9 (copy), p10 (copy), v7 (ref), RuntimeLib (copy), Maid (copy), CollectionService (copy), Players (copy), FalconState (copy), FALCON_STATE_ATTRIBUTE (copy), StatefulEntityTag (copy)
        local v8 = Maid.new()
        local v9 = false

        p10:GiveTask(v8)

        local v10

        v10 = function() -- line: 137
            -- upvalues: v10 (ref), p11 (copy), v8 (copy), v9 (ref), p9 (copy), p10 (copy), v7 (ref), RuntimeLib (copy), Maid (copy), CollectionService (copy), Players (copy), FalconState (copy), FALCON_STATE_ATTRIBUTE (copy), StatefulEntityTag (copy)
            if not v7 or p9.spawnedFalconEntities[p11] ~= nil then
                v8:DoCleaning()

                return nil
            end

            if p9.initializingFalconEntities[p11] ~= nil then
                if not v9 then
                    v9 = true
                    task.spawn(function() -- line: 153
                        -- upvalues: v10 (ref), p11 (copy), v9 (ref), p9 (copy), v7 (ref)
                        while v7 and p9.initializingFalconEntities[p11] ~= nil do
                            task.wait(0.1)
                        end

                        v9 = false
                        v10()
                    end)
                end
            elseif CollectionService:HasTag(p11, StatefulEntityTag.FALCON) then
                local OwnerId = p11:GetAttribute("OwnerId")
                local EntityUUID = p11:GetAttribute("EntityUUID")
                local Attribute = p11:GetAttribute(FALCON_STATE_ATTRIBUTE)

                if type(OwnerId) == "number" and type(EntityUUID) == "string" and type(Attribute) == "number" and not (Attribute < FalconState.SPAWNING or FalconState.AGGRO < Attribute) then
                    local PlayerByUserId = Players:GetPlayerByUserId(OwnerId)

                    if PlayerByUserId then
                        p9.initializingFalconEntities[p11] = true

                        local v11

                        RuntimeLib.try(function() -- line: 195
                            -- upvalues: EntityUUID (copy), Attribute (copy), PlayerByUserId (copy), v11 (ref), p11 (copy), p9 (copy)
                            v11 = p9:spawnFalcon(p11, PlayerByUserId, EntityUUID, Attribute)
                        end, nil, function() -- line: 197
                            -- upvalues: p11 (copy), p9 (copy)
                            p9.initializingFalconEntities[p11] = nil
                        end)

                        if v7 then
                            p9.spawnedFalconEntities[p11] = true
                            p9.ownerFalconMap[PlayerByUserId] = v11

                            local v12 = Maid.new()

                            p10:GiveTask(v12)
                            v12:GiveTask(p11.Destroying:Connect(function() -- line: 215
                                -- upvalues: v12 (copy)
                                return v12:DoCleaning()
                            end))
                            v12:GiveTask(function() -- line: 218
                                -- upvalues: PlayerByUserId (copy), v11 (ref), p11 (copy), p9 (copy)
                                p9.spawnedFalconEntities[p11] = nil

                                if p9.ownerFalconMap[PlayerByUserId] == v11 then
                                    p9.ownerFalconMap[PlayerByUserId] = nil
                                end

                                v11:destroy()
                            end)

                            if p11.Parent == nil then
                                v12:DoCleaning()
                            end

                            v8:DoCleaning()

                            return
                        end

                        v11:destroy()
                        v8:DoCleaning()
                    end
                end
            end

            return nil
        end

        v8:GiveTask(p11:GetAttributeChangedSignal("OwnerId"):Connect(v10))
        v8:GiveTask(p11:GetAttributeChangedSignal("EntityUUID"):Connect(v10))
        v8:GiveTask(p11:GetAttributeChangedSignal(FALCON_STATE_ATTRIBUTE):Connect(v10))
        v8:GiveTask(Players.PlayerAdded:Connect(v10))
        v10()
    end))
    default.Client:OnEvent("SendFalcon", function(p12) -- line: 238
        -- upvalues: p9 (copy)
        local v13 = p9.ownerFalconMap[p12.player]

        if not v13 then
            return nil
        end

        v13:setStrikeZoneEpicenter(p12.strikeZoneEpicenter)
    end):andThen(function(p13) -- line: 247
        -- upvalues: p10 (copy)
        p10:GiveTask(p13)
    end)
    p10:GiveTask(default.Client:Get("FalconsEyeMarked"):Connect(function(p14) -- line: 251
        -- upvalues: p9 (copy)
        local v14 = p9.ownerFalconMap[p14.giver]

        if not v14 then
            return nil
        end

        v14:setTarget(p14.target)
    end))
    p10:GiveTask(default.Client:Get("FalconsEyeUnmarked"):Connect(function(p15) -- line: 260
        -- upvalues: p9 (copy)
        local v15 = p9.ownerFalconMap[p15.giver]

        if not v15 then
            return nil
        end

        v15:setTarget(nil)
    end))
    p10:GiveTask(default.Client:Get("FalconPositionSync"):Connect(function(p16, p17) -- line: 269
        -- upvalues: p9 (copy)
        local v16 = p9.ownerFalconMap[p16]

        if not v16 then
            return nil
        end

        v16:setPosition(p17)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 279
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 281
end

function self.onAbilityUsed(p22, p23, p24) -- line: 283
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), AbilityId (copy), BedwarsKit (copy), default (copy), GameSound (copy)
    if p23 ~= Players.LocalPlayer.Character or p24:isCancelled() or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.FALCONER) or p24.userCharacter ~= Players.LocalPlayer.Character then
        return nil
    end

    if p24.ability == AbilityId.RECALL_FALCON then
        local v17 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

        if v17 ~= nil then
            v17 = v17.falconer

            if v17 ~= nil then
                v17 = v17.sounds

                if v17 ~= nil then
                    v17 = v17.recallSound
                end
            end
        end

        if v17 == nil then
            v17 = GameSound.FALCONER_RECALL_FALCON
        end

        AudioManager:playAudio(v17, {
            rollOffMaxDistance = 50,
            position = p24.userCharacter:GetPivot().Position,
            category = AudioCategory.EFFECTS
        })
        default.Client:Get("RecallFalconRequested"):SendToServer()
    elseif p24.ability == AbilityId.ACTIVATE_FALCON_INDICATOR then
        if p22.indicator then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character:SetAttribute("Transparency", 0)
            end

            p22:setIndicatorTransparency(1)
            p22.maid:DoCleaning()
            p22:disableIndicator(true)
        else
            p22:activateIndicator()
        end
    elseif p24.ability == AbilityId.SEND_FALCON then
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character:SetAttribute("Transparency", 0)
        end

        p22:setIndicatorTransparency(1)
        p22.maid:DoCleaning()
        p22:disableIndicator(true)
        p22:enableRecallFalcon(Players.LocalPlayer)

        local v18 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

        if v18 ~= nil then
            v18 = v18.falconer

            if v18 ~= nil then
                v18 = v18.sounds

                if v18 ~= nil then
                    v18 = v18.sendSound
                end
            end
        end

        if v18 ~= "" and v18 then
            AudioManager:playAudio(v18, {
                rollOffMaxDistance = 50,
                position = p24.userCharacter:GetPivot().Position,
                category = AudioCategory.EFFECTS
            })
        end
    end
end

function self.disableRecallFalcon(p25, p26) -- line: 359
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), AbilityId (copy)
    if p26 ~= Players.LocalPlayer then
        return nil
    end

    p25.recallFalconAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.RECALL_FALCON)

    if not p25.recallFalconAbility then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p25.recallFalconAbility, AbilityState.DISABLED)
end

function self.enableRecallFalcon(p27, p28) -- line: 369
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy)
    if p28 ~= Players.LocalPlayer or not p27.recallFalconAbility then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p27.recallFalconAbility, AbilityState.READY)
end

function self.disableSendFalcon(p29, p30) -- line: 378
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), AbilityId (copy)
    if p30 ~= Players.LocalPlayer then
        return nil
    end

    p29.sendFalconAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.ACTIVATE_FALCON_INDICATOR)

    if not p29.sendFalconAbility then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p29.sendFalconAbility, AbilityState.DISABLED)
end

function self.enableSendFalcon(p31, p32) -- line: 388
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy)
    if p32 ~= Players.LocalPlayer or not p31.sendFalconAbility then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p31.sendFalconAbility, AbilityState.READY)
end

function self.activateIndicator(p33) -- line: 397
    -- upvalues: Flamework (copy), DeviceUtil (copy), MobileTouchType (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AbilityId (copy), AbilityIndicatorUtil (copy), MAX_STRIKE_ZONE_DISTANCE (copy), SEND_BIRD_RANGE (copy), default (copy), v2 (copy), v3 (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character:SetAttribute("Transparency", 0.9)
    end

    if p33.indicator then
        return nil
    end

    local v19 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

    if v19 ~= nil then
        v19 = v19.falconer

        if v19 ~= nil then
            v19 = v19.targetingIndicator
        end
    end

    if v19 == nil then
        v19 = ReplicatedStorage.Assets.Misc.FalconerIndicator
    end

    p33.indicator = v19:Clone()
    p33.indicator.Parent = Workspace

    local v20 = Vector3.new()
    local v21 = false
    local v22 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Send Falcon",
        boundFunction = function(_, p35, p36) -- boundFunction | line: 424
            -- upvalues: v20 (ref), v21 (ref), Flamework (copy), AbilityId (copy), default (copy)
            if p35 ~= Enum.UserInputState.Begin then
                return nil
            end

            local v23 = v20

            if not (v23 and v21) then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.SEND_FALCON, p36, {
                target = v23
            })
            default.Client:Get("SendFalconRequested"):SendToServer({
                strikeZoneEpicenter = v23
            })
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 441
                -- upvalues: v20 (ref), v21 (ref), Flamework (copy), AbilityId (copy), default (copy)
                local v24 = v20

                if not (v24 and v21) then
                    return nil
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.SEND_FALCON, nil, {
                    target = v24
                })
                default.Client:Get("SendFalconRequested"):SendToServer({
                    strikeZoneEpicenter = v24
                })
            end
        }
    })

    p33.maid:GiveTask(v22)

    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 457
        -- upvalues: p33 (copy), v20 (ref), v21 (ref), connection (ref), DeviceUtil (copy), Players (copy), AbilityIndicatorUtil (copy), MAX_STRIKE_ZONE_DISTANCE (copy), SEND_BIRD_RANGE (copy), v2 (copy), v3 (copy)
        if not p33.camera then
            return nil
        end

        if not p33.indicator then
            connection:Disconnect()

            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if Character then
            local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
            local v25 = if DeviceUtil.isMobileControls() then p33.camera.CFrame.LookVector.Unit else UnitRay.Direction

            v20 = AbilityIndicatorUtil:calculateBlockTargetPoint(p33.camera.CFrame.Position, v25, SEND_BIRD_RANGE, Character)

            if v20 then
                local v26 = Vector3.new(p33.camera.CFrame.Position.X, v20.Y, p33.camera.CFrame.Position.Z)

                p33.indicator:PivotTo(CFrame.lookAt(v20, v26) * CFrame.Angles(0, 3.141592653589793, 0))

                if not p33.indicatorShown then
                    p33:setIndicatorTransparency(0)
                    p33.indicatorShown = true
                end

                v21 = (v20 - Character).Magnitude <= MAX_STRIKE_ZONE_DISTANCE

                local v27 = if v21 then v2 else v3

                for v28, child in (p33.indicator:GetChildren()) do
                    local _ = v28 - 1

                    if child:IsA("BasePart") then
                        child.Color = v27
                    end
                end
            else
                v21 = false

                if p33.indicatorShown then
                    p33:setIndicatorTransparency(1)
                    p33.indicatorShown = false
                end
            end

            return
        end

        v21 = false

        return nil
    end)
end

function self.disableIndicator(p37, p38) -- line: 508
    -- upvalues: ContextActionService (copy), Players (copy)
    local indicator = p37.indicator

    if indicator ~= nil then
        indicator:Destroy()
    end

    p37.indicator = nil
    ContextActionService:UnbindAction("Send Falcon")

    if p38 then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character:SetAttribute("Transparency", 0)
    end
end

function self.setIndicatorTransparency(p39, p40) -- line: 523
    if not p39.indicator then
        return nil
    end

    for v29, child in (p39.indicator:GetChildren()) do
        local _ = v29 - 1

        if child:IsA("Part") or child:IsA("MeshPart") or child:IsA("UnionOperation") then
            child.Transparency = p40
        end
    end
end

function self.mountFalconHealthbarGui(p41) -- line: 537
    -- upvalues: CreateRoduxApp (copy), FalconHealthbarAppWrapper (copy)
    if not p41.falconInstance then
        return nil
    end

    p41:unmountFalconHealthbarGui()
    p41.falconHealthbarGui = CreateRoduxApp("FalconHealthbar", FalconHealthbarAppWrapper, {
        instance = p41.falconInstance
    })
end

function self.unmountFalconHealthbarGui(p42) -- line: 548
    -- upvalues: src (copy)
    if p42.falconHealthbarGui then
        src.unmount(p42.falconHealthbarGui)
        p42.falconHealthbarGui = nil
    end
end

function self.setFalconReference(p43, p44) -- line: 555
    p43.falconInstance = p44
    p43:mountFalconHealthbarGui()
end

function self.clearFalconReference(p45, p46) -- line: 559
    if p45.falconInstance ~= p46 then
        return nil
    end

    p45.falconInstance = nil
    p45:unmountFalconHealthbarGui()
end

function self.spawnFalcon(_, p48, p49, p50, p51) -- line: 566
    -- upvalues: StatefulEntityUtil (copy), FalconClient (copy)
    local v30 = StatefulEntityUtil:getGameEntityCFrame(p48)

    return FalconClient.new(v30, p50, p48, p49, p51)
end

KnitClient.CreateController(self.new())

return nil
