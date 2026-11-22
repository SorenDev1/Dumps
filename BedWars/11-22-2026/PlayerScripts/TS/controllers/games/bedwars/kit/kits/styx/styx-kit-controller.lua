-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, AudioManager = out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, ReplicatedStorage, RunService = services.Lighting, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local StyxKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "styx", "styx-kit-balance").StyxKitBalance
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "StyxKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 46
    -- upvalues: Maid (copy), signal (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.STYX)
    p1.Name = "StyxKitController"
    p1.culledParts = {}
    p1.entrancePortals = {}
    p1.exitPortals = {}
    p1.ghostStateMaid = Maid.new()
    p1.initialCameraMinZoom = 0
    p1.initialCameraMaxZoom = 0
    p1.entrancePortalDoorClosedXPosition = 0.8
    p1.entrancePortalDoorOpenXPosition = 2
    p1.exitPortalDoorOpenXPosition = 1.8
    p1.exitPortalCooldownSignal = signal.new()
end

function self.onKitLocalActivated(p2, p3) -- line: 60
    -- upvalues: make (copy), Lighting (copy), Players (copy)
    p2.colorCorrectionEffect = make("ColorCorrectionEffect", {
        Name = "StyxColorCorrectionEffect",
        Saturation = -0.3,
        Enabled = false,
        TintColor = Color3.fromRGB(87, 255, 219),
        Parent = Lighting
    })
    p3:GiveTask(p2.colorCorrectionEffect)
    p2.initialCameraMinZoom = 0
    p2.initialCameraMaxZoom = Players.LocalPlayer.CameraMaxZoomDistance
end

function self.onKitLocalDeactivated(_) -- line: 76
end

function self.onKitReplicationActivated(p5, p6) -- line: 78
    -- upvalues: RuntimeLib (copy), BlockEngine (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Linear (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy), BedwarsKit (copy), StyxKitBalance (copy), default2 (copy), GameSound (copy)
    p6:GiveTask(default2.Client:Get("StyxSpawnEntrancePortalFromServer"):Connect(function(p7) -- line: 80
        -- upvalues: p5 (copy), DeviceUtil (copy), KnitClient2 (copy), Players (copy)
        p7.entrancePortalData.blockPosition = p7.entrancePortalData.blockPosition
        table.insert(p5.entrancePortals, p7.entrancePortalData)

        if p7.entrancePortalData.player ~= Players.LocalPlayer then
            return
        end

        local exitPortals = p5.exitPortals

        local function v3(p8) -- line: 88
            -- upvalues: p7 (copy), p5 (copy), DeviceUtil (copy), KnitClient2 (copy)
            if p8.killingTeamId ~= p7.entrancePortalData.teamId or not p8.proximityPrompt then
                return
            end

            p8.proximityPrompt:Destroy()
            p8.proximityPrompt = nil

            local v4 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
                ObjectText = "Styx's Exit Portal",
                ActionText = "Connect",
                AutoLocalize = false,
                RequiresLineOfSight = false,
                MaxActivationDistance = 10,
                ClickablePrompt = DeviceUtil.isMobileControls(),
                KeyboardKeyCode = Enum.KeyCode.F,
                Parent = p8.promptParent
            })

            if not v4 then
                return nil
            end

            p8.proximityPrompt = v4
            v4.Triggered:Connect(function(_) -- line: 107
                -- upvalues: p8 (copy), p5 (copy)
                p5:tryOpenExitPortal(p8)
            end)
        end

        for v5, v6 in exitPortals do
            v3(v6, v5 - 1, exitPortals)
        end
    end))
    p6:GiveTask(default2.Client:Get("StyxSpawnExitPortalFromServer"):Connect(function(p10) -- line: 119
        -- upvalues: p5 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy)
        if not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.STYX) then
            return nil
        end

        p5:spawnExitPortal(p10.exitPortalData, true)
    end))
    p6:GiveTask(default2.Client:Get("StyxDespawnExitPortalFromServer"):Connect(function(p11) -- line: 127
        -- upvalues: p5 (copy)
        local v7

        for v8, v9 in p5.exitPortals do
            local _ = v8 - 1

            if v9.uuid == p11.exitPortalData.uuid == true then
                v7 = v9
                break
            end

            v7 = nil
        end

        if not v7 then
            return nil
        end

        p5:despawnExitPortal(v7, p11.lastTeleportEndTime)
    end))
    p6:GiveTask(default2.Client:Get("StyxOpenExitPortalFromServer"):Connect(function(p12) -- line: 149
        -- upvalues: p5 (copy), BlockEngine (copy), DeviceUtil (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), StyxKitBalance (copy)
        local v10

        for v11, v12 in p5.exitPortals do
            local _ = v11 - 1

            if v12.uuid == p12.exitPortalData.uuid == true then
                v10 = v12
                break
            end

            v10 = nil
        end

        local v13 = if not v10 then p5:spawnExitPortal(p12.exitPortalData, false) else nil

        if not (v10 or v13) then
            return nil
        end

        if v10 then
            v13 = v10
        end

        v13.connectedEntrancePortalUUID = p12.exitPortalData.connectedEntrancePortalUUID

        for v14, v15 in p5.exitPortals do
            local _ = v14 - 1

            if v15.uuid == p12.exitPortalData.uuid == true then
                break
            end
        end

        local connectedEntrancePortalUUID = p12.exitPortalData.connectedEntrancePortalUUID

        if connectedEntrancePortalUUID == "" or not connectedEntrancePortalUUID then
            return nil
        end

        local v16

        for v17, v18 in p5.entrancePortals do
            local _ = v17 - 1

            if v18.uuid == p12.exitPortalData.connectedEntrancePortalUUID == true then
                v16 = v18
                break
            end

            v16 = nil
        end

        if not v16 then
            return nil
        end

        local v19 = BlockEngine:getStore():getBlockAt(v16.blockPosition)

        if v19 then
            if v16.whirpoolSpinHeartbeatConnection then
                v16.whirpoolSpinHeartbeatConnection:Disconnect()
            end

            local v20 = p5:openEntrancePortalVisuals(v19, v16)

            if v20 then
                v16.whirpoolSpinHeartbeatConnection = v20
            end
        end

        if v13.model then
            if v13.whirpoolSpinHeartbeatConnection then
                v13.whirpoolSpinHeartbeatConnection:Disconnect()
            end

            local v21 = p5:openExitPortalVisuals(v13.model, v13)

            if v21 then
                v13.whirpoolSpinHeartbeatConnection = v21
            end
        end

        local worldPosition = v16.worldPosition
        local model = v13.model

        if model ~= nil then
            model = model:GetPivot().Position
        end

        if model then
            local clone = ReplicatedStorage.Assets.Misc.StyxPortalBeam:Clone()

            clone.Parent = Workspace
            clone.BeamPoint1:PivotTo(CFrame.new(worldPosition))
            clone.BeamPoint2:PivotTo(CFrame.new(model))
            v16.beam = clone
            v13.beam = clone
        end

        local killingTeamId = p12.exitPortalData.killingTeamId
        local v22 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v22 ~= nil then
            v22 = v22.id
        end

        if killingTeamId ~= v22 then
            return nil
        end

        local v24 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Teleport",
            AutoLocalize = false,
            RequiresLineOfSight = false,
            MaxActivationDistance = 10,
            ObjectText = "Styx's Portal\n" .. tostring(StyxKitBalance.PORTAL_USE_COUNT_MAX) .. "/" .. tostring(StyxKitBalance.PORTAL_USE_COUNT_MAX) .. " uses remaining",
            ClickablePrompt = DeviceUtil.isMobileControls(),
            KeyboardKeyCode = Enum.KeyCode.F,
            Parent = p12.exitPortalData.connectedEntrancePortalBlock
        })

        if not v24 then
            return nil
        end

        v16.proximityPrompt = v24
        v24.Triggered:Connect(function(_) -- line: 271
            -- upvalues: v16 (ref), p5 (copy)
            p5:tryUseEntrancePortal(v16)
        end)

        if v13.proximityPrompt then
            v13.proximityPrompt:Destroy()
            v13.proximityPrompt = nil
        end
    end))
    p6:GiveTask(default2.Client:Get("UseStyxPortalFromServer"):Connect(function(p14) -- line: 281
        -- upvalues: p5 (copy), RuntimeLib (copy), BlockEngine (copy), AudioManager (copy), Linear (copy), make (copy), Players (copy), Workspace (copy), default (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy), StyxKitBalance (copy), GameSound (copy)
        local player = p14.player

        if not player then
            return nil
        end

        local v25 = EntityUtil:getEntity(player)

        if not v25 or not RuntimeLib.instanceof(v25, PlayerEntity) then
            return nil
        end

        local Character = player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return nil
        end

        local v26

        for v27, v28 in p5.entrancePortals do
            local _ = v27 - 1

            if p14.entrancePortalData.uuid == v28.uuid == true then
                v26 = v28
                break
            end

            v26 = nil
        end

        if v26 then
            local proximityPrompt = v26.proximityPrompt

            if p14.usesRemaining <= 0 then
                local v29 = BlockEngine:getStore():getBlockAt(v26.blockPosition)

                if v29 then
                    p5:closeEntrancePortalVisuals(v29, v26.whirpoolSpinHeartbeatConnection, v26, v26.proximityPrompt)
                end
            elseif proximityPrompt then
                proximityPrompt.ObjectText = "Styx's Portal\n" .. tostring(p14.usesRemaining) .. "/" .. tostring(StyxKitBalance.PORTAL_USE_COUNT_MAX) .. " uses remaining"
            end
        end

        local v31 = make("Part", {
            Size = Vector3.new(1, 1, 1),
            Anchored = true,
            CanCollide = false,
            Transparency = 1,
            CFrame = CFrame.new(p14.startPosition),
            Parent = Workspace
        })
        local v32 = AudioManager:playAudio(GameSound.UMBRA_TELEPORT_LOOP, {
            rollOffMaxDistance = 120,
            rollOffMinDistance = 50,
            looped = true,
            volumeMultiplier = 2,
            parent = v31
        })

        if player == Players.LocalPlayer then
            local CurrentCamera = Workspace.CurrentCamera

            if v31 and CurrentCamera then
                CurrentCamera.CameraSubject = v31
            end

            if v31 then
                v31.Anchored = true
            end

            ClientStore:dispatch({
                type = "UnequipItemInHand",
                equip = false
            })

            if p5.colorCorrectionEffect then
                p5.colorCorrectionEffect.Enabled = true
            end
        end

        local _ = (p14.endPosition - p14.startPosition).Unit

        default(p14.duration, Linear, function(p15) -- line: 377
            -- upvalues: p14 (copy), v31 (copy)
            v31:PivotTo(CFrame.new(p14.startPosition):Lerp(CFrame.new(p14.endPosition), p15))
        end):Wait()
        v32:Stop()
        v31:Destroy()
    end))
    p6:GiveTask(default2.Client:Get("FinishStyxPortalTeleportFromServer"):Connect(function(p16) -- line: 386
        -- upvalues: p5 (copy), Players (copy), Workspace (copy), ClientStore (copy)
        if p16.player ~= Players.LocalPlayer then
            return
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChildOfClass("Humanoid")
        end

        if Character then
            Workspace.CurrentCamera.CameraSubject = Character
        end

        if p5.colorCorrectionEffect then
            p5.colorCorrectionEffect.Enabled = false
        end

        ClientStore:dispatch({
            type = "UnequipItemInHand",
            equip = true
        })
    end))
    p6:GiveTask(default2.Client:Get("StyxDestroyEntrancePortalBlockFromServer"):Connect(function(p17) -- line: 412
        -- upvalues: p5 (copy)
        local exitPortals = p5.exitPortals
        local t5 = {}
        local n1 = 0

        for v33, v34 in exitPortals do
            local _ = v33 - 1

            if v34.connectedEntrancePortalUUID == p17.entrancePortalData.uuid == true then
                n1 += 1
                t5[n1] = v34
            end
        end

        for v35, v36 in t5 do
            local _ = v35 - 1

            p5:despawnExitPortal(v36)
        end

        local v37

        for v38, v39 in p5.entrancePortals do
            local _ = v38 - 1

            if v39.uuid == p17.entrancePortalData.uuid == true then
                v37 = v39
                break
            end

            v37 = nil
        end

        if not v37 then
            return nil
        end

        local entrancePortals = p5.entrancePortals
        local t6 = {}
        local n2 = 0

        for v40, v41 in entrancePortals do
            local _ = v40 - 1

            if v41.uuid ~= p17.entrancePortalData.uuid == true then
                n2 += 1
                t6[n2] = v41
            end
        end

        p5.entrancePortals = t6

        if v37.proximityPrompt then
            v37.proximityPrompt:Destroy()
        end

        if v37.whirpoolSpinHeartbeatConnection then
            v37.whirpoolSpinHeartbeatConnection:Disconnect()
        end

        if v37.beam then
            v37.beam:Destroy()
        end
    end))
    p6:GiveTask(default2.Client:Get("StyxStartGhostStateFromServer"):Connect(function(p18) -- line: 482
        -- upvalues: p5 (copy), Players (copy), RunService (copy), Workspace (copy), StyxKitBalance (copy)
        if p18.player == Players.LocalPlayer then
            if p5.colorCorrectionEffect then
                p5.colorCorrectionEffect.Enabled = true
            end

            local connection = RunService.Heartbeat:Connect(function() -- line: 497
                -- upvalues: p5 (copy), Players (copy), Workspace (copy), StyxKitBalance (copy)
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart
                end

                if not Character then
                    return nil
                end

                local v42 = OverlapParams.new()

                v42.FilterType = Enum.RaycastFilterType.Exclude
                v42.FilterDescendantsInstances = p5.culledParts

                local PartBoundsInBox = Workspace:GetPartBoundsInBox(Character.CFrame, Vector3.new(1, 1, 1) * StyxKitBalance.BLOCK_CULL_RADIUS, v42)

                local function v43(p19) -- line: 514
                    -- upvalues: p5 (copy), StyxKitBalance (copy)
                    if p19.CollisionGroup == "StyxGhost" or not p19:IsA("BasePart") or p19:GetAttribute("Block") ~= true then
                        return nil
                    end

                    table.insert(p5.culledParts, p19)

                    local Transparency = p19.Transparency

                    p19.Transparency = StyxKitBalance.BLOCK_TRANSPARENCY

                    local CanCollide = p19.CanCollide

                    p19.CanCollide = false
                    p5.ghostStateMaid:GiveTask(function() -- line: 531
                        -- upvalues: p19 (copy), Transparency (copy), CanCollide (copy)
                        p19.Transparency = Transparency
                        p19.CanCollide = CanCollide
                    end)

                    local Children = p19:GetChildren()

                    local function v44(p20) -- line: 537
                        -- upvalues: p5 (copy), StyxKitBalance (copy)
                        if not p20:IsA("BasePart") then
                            return nil
                        end

                        local culledParts = p5.culledParts

                        if table.find(culledParts, p20) ~= nil then
                            return nil
                        end

                        table.insert(p5.culledParts, p20)

                        local Transparency = p20.Transparency

                        p20.Transparency = StyxKitBalance.BLOCK_TRANSPARENCY

                        local CanCollide = p20.CanCollide

                        p20.CanCollide = false
                        p5.ghostStateMaid:GiveTask(function() -- line: 553
                            -- upvalues: p20 (copy), Transparency (copy), CanCollide (copy)
                            p20.Transparency = Transparency
                            p20.CanCollide = CanCollide
                        end)
                    end

                    for v45, v46 in Children do
                        v44(v46, v45 - 1, Children)
                    end
                end

                for v47, v48 in PartBoundsInBox do
                    v43(v48, v47 - 1, PartBoundsInBox)
                end
            end)

            if connection then
                p5.ghostStateMaid:GiveTask(connection)
            end
        else
            local Character = p18.player.Character

            if Character then
                Character:SetAttribute("Transparency", 0.6)
            end
        end
    end))
    p6:GiveTask(default2.Client:Get("StyxEndGhostStateFromServer"):Connect(function(p21) -- line: 578
        -- upvalues: p5 (copy), Players (copy)
        if p21.player ~= Players.LocalPlayer then
            return
        end

        if p5.colorCorrectionEffect then
            p5.colorCorrectionEffect.Enabled = false
        end

        p5.ghostStateMaid:DoCleaning()
        table.clear(p5.culledParts)
    end))
    p6:GiveTask(p5.exitPortalCooldownSignal:Connect(function(p22) -- line: 592
        -- upvalues: p5 (copy)
        local exitPortals = p5.exitPortals

        local function v49(p23) -- line: 594
            return not not p23.proximityPrompt
        end

        local t7 = {}
        local n3 = 0

        for v50, v51 in exitPortals do
            local _ = v50 - 1

            if not not v51.proximityPrompt == true then
                n3 += 1
                t7[n3] = v51
            end
        end

        for v52, v53 in t7 do
            local _ = v52 - 1

            v53.proximityPrompt.ActionText = p5:getPortalPromptText(p22)
        end
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 615
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 617
end

function self.onAbilityUsed(_, _, _) -- line: 619
end

function self.KnitStart(p31) -- line: 621
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p31)
end

function self.spawnExitPortal(p32, p33, p34) -- line: 624
    -- upvalues: DeviceUtil (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy)
    table.insert(p32.exitPortals, p33)

    local clone = ReplicatedStorage.Assets.Misc.StyxPortal:Clone()

    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(p33.worldPosition))
    p33.model = clone
    p33.promptParent = clone.Pivot.PromptParent
    p33.particleEmitter = clone.Pivot.StyxPortalParticleUp.Smoke

    if p34 then
        if p32:getThisPlayersCurrentEntrancePortal() then
            local v54 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
                ObjectText = "Styx's Exit Portal",
                AutoLocalize = false,
                RequiresLineOfSight = false,
                MaxActivationDistance = 10,
                ActionText = p32:getPortalPromptText(),
                ClickablePrompt = DeviceUtil.isMobileControls(),
                KeyboardKeyCode = Enum.KeyCode.F,
                Parent = p33.promptParent
            })

            if v54 then
                p33.proximityPrompt = v54
                v54.Triggered:Connect(function(_) -- line: 656
                    -- upvalues: p32 (copy), p33 (copy)
                    p32:tryOpenExitPortal(p33)
                end)
            end

            return p33
        end

        local v55 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ObjectText = "Needs an Entrance Portal",
            ActionText = "",
            AutoLocalize = false,
            RequiresLineOfSight = false,
            MaxActivationDistance = 10,
            Parent = p33.promptParent
        })

        if not v55 then
            return p33
        end

        p33.proximityPrompt = v55
    end

    return p33
end

function self.despawnExitPortal(p36, p37, p38) -- line: 677
    -- upvalues: BlockEngine (copy), Workspace (copy)
    local v56

    for v57, v58 in p36.entrancePortals do
        local _ = v57 - 1

        if v58.uuid == p37.connectedEntrancePortalUUID == true then
            v56 = v58
            break
        end

        v56 = nil
    end

    if v56 then
        local v59 = BlockEngine:getStore():getBlockAt(v56.blockPosition)

        if v59 then
            p36:closeEntrancePortalVisuals(v59, v56.whirpoolSpinHeartbeatConnection, v56, v56.proximityPrompt)
        end
    end

    if p38 ~= 0 and p38 == p38 and p38 then
        p36:hideExitPortalExceptParticleAndBeam(p37)

        while Workspace:GetServerTimeNow() < p38 do
            task.wait(0.1)
        end
    end

    if p37.beam then
        p37.beam:Destroy()
    end

    local exitPortals = p36.exitPortals
    local t8 = {}
    local n4 = 0

    for v60, v61 in exitPortals do
        local _ = v60 - 1

        if v61.uuid ~= p37.uuid == true then
            n4 += 1
            t8[n4] = v61
        end
    end

    p36.exitPortals = t8

    if p37.model then
        p37.model:Destroy()
    end
end

function self.tryOpenExitPortal(p39, p40) -- line: 748
    -- upvalues: Flamework (copy), ClientSyncEvents (copy), CooldownId (copy), StyxKitBalance (copy), default2 (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.STYX_ENTRANCE_PORTAL) then
        return nil
    end

    if default2.Client:Get("StyxTryOpenExitPortalFromClient"):CallServer(p40.uuid) then
        local cooldown = ClientSyncEvents.AbilityCooldownModifierCheck:fire(StyxKitBalance.PORTAL_OPEN_COOLDOWN_SECONDS).cooldown

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.STYX_ENTRANCE_PORTAL, cooldown, {
            cooldownBar = {
                color = Color3.fromRGB(80, 80, 255)
            }
        })
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(CooldownId.STYX_ENTRANCE_PORTAL, "styx_entrance_portal_cooldown_update", function() -- line: 762
            -- upvalues: p39 (copy)
            p39.exitPortalCooldownSignal:Fire(false)
        end)
        p39.exitPortalCooldownSignal:Fire(true)
    end
end

function self.tryUseEntrancePortal(_, p42) -- line: 768
    -- upvalues: default2 (copy)
    default2.Client:Get("UseStyxPortalFromClient"):SendToServer({
        entrancePortalData = p42
    })
end

function self.getThisPlayersCurrentEntrancePortal(p43) -- line: 773
    -- upvalues: Players (copy)
    local entrancePortals = p43.entrancePortals

    local function v62(p44) -- line: 775
        -- upvalues: Players (copy)
        return p44.player == Players.LocalPlayer
    end

    for v63, v64 in entrancePortals do
        local _ = v63 - 1

        if v64.player == Players.LocalPlayer == true then
            return v64
        end
    end

    return nil
end

function self.openEntrancePortalVisuals(p45, p46, _) -- line: 789
    -- upvalues: Linear (copy), RunService (copy), default (copy)
    if not p46 then
        return nil
    end

    local Styx_Gate = p46:FindFirstChild("Styx_Gate")

    if Styx_Gate ~= nil then
        Styx_Gate = Styx_Gate:FindFirstChild("Pivot")

        if Styx_Gate ~= nil then
            Styx_Gate = Styx_Gate:FindFirstChild("left cover")
        end
    end

    local Styx_Gate2 = p46:FindFirstChild("Styx_Gate")

    if Styx_Gate2 ~= nil then
        Styx_Gate2 = Styx_Gate2:FindFirstChild("Pivot")

        if Styx_Gate2 ~= nil then
            Styx_Gate2 = Styx_Gate2:FindFirstChild("right cover")
        end
    end

    if Styx_Gate and Styx_Gate2 then
        local Position = p46:GetPivot().Position
        local v65 = Styx_Gate.Position - Position
        local v66 = Styx_Gate2.Position - Position
        local v67 = Vector3.new(p45.entrancePortalDoorOpenXPosition, v65.Y, v65.Z)
        local v69 = Vector3.new(-p45.entrancePortalDoorOpenXPosition, v66.Y, v66.Z)
        local v70 = Position + v65
        local v71 = Position + v66
        local v72 = Position + v67
        local v73 = Position + v69
        local v74 = CFrame.new(v70)
        local v75 = CFrame.new(v71)
        local v76 = CFrame.new(v72)
        local v77 = CFrame.new(v73)
        local Styx_Gate3 = Styx_Gate

        default(0.5, Linear, function(p48) -- line: 822
            -- upvalues: v74 (copy), v76 (copy), Styx_Gate3 (copy)
            Styx_Gate3:PivotTo(v74:Lerp(v76, p48))
        end):Play()

        local Styx_Gate4 = Styx_Gate2

        default(0.5, Linear, function(p49) -- line: 825
            -- upvalues: v75 (copy), v77 (copy), Styx_Gate4 (copy)
            Styx_Gate4:PivotTo(v75:Lerp(v77, p49))
        end):Play()
    end

    local Styx_Gate3 = p46:FindFirstChild("Styx_Gate")

    if Styx_Gate3 ~= nil then
        Styx_Gate3 = Styx_Gate3:FindFirstChild("Pivot")

        if Styx_Gate3 ~= nil then
            Styx_Gate3 = Styx_Gate3:FindFirstChild("StyxPortalParticleDown")

            if Styx_Gate3 ~= nil then
                Styx_Gate3 = Styx_Gate3:FindFirstChild("Smoke")
            end
        end
    end

    if Styx_Gate3 then
        Styx_Gate3.Enabled = true
    end

    local Styx_Gate4 = p46:FindFirstChild("Styx_Gate")

    if Styx_Gate4 ~= nil then
        Styx_Gate4 = Styx_Gate4:FindFirstChild("Pivot")

        if Styx_Gate4 ~= nil then
            Styx_Gate4 = Styx_Gate4:FindFirstChild("tornado")
        end
    end

    local Styx_Gate5 = p46:FindFirstChild("Styx_Gate")

    if Styx_Gate5 ~= nil then
        Styx_Gate5 = Styx_Gate5:FindFirstChild("Pivot")

        if Styx_Gate5 ~= nil then
            Styx_Gate5 = Styx_Gate5:FindFirstChild("tornado1")
        end
    end

    if Styx_Gate4 and Styx_Gate5 then
        local Heartbeat = RunService.Heartbeat
        local Styx_Gate = Styx_Gate4
        local Styx_Gate2 = Styx_Gate5

        return (Heartbeat:Connect(function() -- line: 862
            -- upvalues: Styx_Gate (copy), Styx_Gate2 (copy)
            Styx_Gate.CFrame = Styx_Gate.CFrame * CFrame.Angles(0, 0.06981317007977318, 0)
            Styx_Gate2.CFrame = Styx_Gate2.CFrame * CFrame.Angles(0, -0.12217304763960307, 0)
        end))
    end

    return nil
end

function self.closeEntrancePortalVisuals(p50, p51, p52, _, p54) -- line: 875
    -- upvalues: Linear (copy), default (copy)
    if not p51 then
        return nil
    end

    local Styx_Gate = p51:FindFirstChild("Styx_Gate")

    if Styx_Gate ~= nil then
        Styx_Gate = Styx_Gate:FindFirstChild("Pivot")

        if Styx_Gate ~= nil then
            Styx_Gate = Styx_Gate:FindFirstChild("left cover")
        end
    end

    local Styx_Gate2 = p51:FindFirstChild("Styx_Gate")

    if Styx_Gate2 ~= nil then
        Styx_Gate2 = Styx_Gate2:FindFirstChild("Pivot")

        if Styx_Gate2 ~= nil then
            Styx_Gate2 = Styx_Gate2:FindFirstChild("right cover")
        end
    end

    if Styx_Gate and Styx_Gate2 then
        local Position = p51:GetPivot().Position
        local v80 = Styx_Gate.Position - Position
        local v81 = Styx_Gate2.Position - Position
        local v82 = Vector3.new(p50.entrancePortalDoorClosedXPosition, v80.Y, v80.Z)
        local v84 = Vector3.new(-p50.entrancePortalDoorClosedXPosition, v81.Y, v81.Z)
        local v85 = Position + v80
        local v86 = Position + v81
        local v87 = Position + v82
        local v88 = Position + v84
        local v89 = CFrame.new(v85)
        local v90 = CFrame.new(v86)
        local v91 = CFrame.new(v87)
        local v92 = CFrame.new(v88)
        local Styx_Gate3 = Styx_Gate

        default(0.5, Linear, function(p55) -- line: 908
            -- upvalues: v89 (copy), v91 (copy), Styx_Gate3 (copy)
            Styx_Gate3:PivotTo(v89:Lerp(v91, p55))
        end):Play()

        local Styx_Gate4 = Styx_Gate2

        default(0.5, Linear, function(p56) -- line: 911
            -- upvalues: v90 (copy), v92 (copy), Styx_Gate4 (copy)
            Styx_Gate4:PivotTo(v90:Lerp(v92, p56))
        end):Play()
    end

    if p52 then
        task.delay(0.5, function() -- line: 917
            -- upvalues: p52 (copy)
            if p52 then
                p52:Disconnect()
            end
        end)
    end

    local Styx_Gate3 = p51:FindFirstChild("Styx_Gate")

    if Styx_Gate3 ~= nil then
        Styx_Gate3 = Styx_Gate3:FindFirstChild("Pivot")

        if Styx_Gate3 ~= nil then
            Styx_Gate3 = Styx_Gate3:FindFirstChild("StyxPortalParticleDown")

            if Styx_Gate3 ~= nil then
                Styx_Gate3 = Styx_Gate3:FindFirstChild("Smoke")
            end
        end
    end

    if Styx_Gate3 then
        Styx_Gate3.Enabled = false
    end

    if p54 then
        p54:Destroy()
    end

    return nil
end

function self.openExitPortalVisuals(p57, p58, p59) -- line: 945
    -- upvalues: Linear (copy), RunService (copy), default (copy)
    if not p58 then
        return nil
    end

    local Pivot = p58:FindFirstChild("Pivot")

    if Pivot ~= nil then
        Pivot = Pivot:FindFirstChild("left_cover")
    end

    local Pivot2 = p58:FindFirstChild("Pivot")

    if Pivot2 ~= nil then
        Pivot2 = Pivot2:FindFirstChild("right_cover")
    end

    if Pivot and Pivot2 then
        local Position = p58:GetPivot().Position
        local v93 = Pivot.Position - Position
        local v94 = Pivot2.Position - Position
        local v95 = Vector3.new(p57.exitPortalDoorOpenXPosition, v93.Y, v93.Z)
        local v97 = Vector3.new(-p57.exitPortalDoorOpenXPosition, v94.Y, v94.Z)
        local v98 = Position + v93
        local v99 = Position + v94
        local v100 = Position + v95
        local v101 = Position + v97
        local v102 = CFrame.new(v98)
        local v103 = CFrame.new(v99)
        local v104 = CFrame.new(v100)
        local v105 = CFrame.new(v101)
        local Pivot3 = Pivot

        default(0.5, Linear, function(p60) -- line: 972
            -- upvalues: v102 (copy), v104 (copy), Pivot3 (copy)
            Pivot3:PivotTo(v102:Lerp(v104, p60))
        end):Play()

        local Pivot4 = Pivot2

        default(0.5, Linear, function(p61) -- line: 975
            -- upvalues: v103 (copy), v105 (copy), Pivot4 (copy)
            Pivot4:PivotTo(v103:Lerp(v105, p61))
        end):Play()
    end

    if p59.particleEmitter then
        p59.particleEmitter.Enabled = true
    end

    local Pivot3 = p58:FindFirstChild("Pivot")

    if Pivot3 ~= nil then
        Pivot3 = Pivot3:FindFirstChild("tornado")
    end

    local Pivot4 = p58:FindFirstChild("Pivot")

    if Pivot4 ~= nil then
        Pivot4 = Pivot4:FindFirstChild("tornado1")
    end

    if Pivot3 and Pivot4 then
        local Heartbeat = RunService.Heartbeat
        local Pivot = Pivot3
        local Pivot2 = Pivot4

        return (Heartbeat:Connect(function() -- line: 995
            -- upvalues: Pivot (copy), Pivot2 (copy)
            Pivot.CFrame = Pivot.CFrame * CFrame.Angles(0, 0.06981317007977318, 0)
            Pivot2.CFrame = Pivot2.CFrame * CFrame.Angles(0, -0.12217304763960307, 0)
        end))
    end

    return nil
end

function self.getPortalPromptText(_, p63) -- line: 1008
    -- upvalues: Flamework (copy), CooldownId (copy)
    if if p63 == nil then Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.STYX_ENTRANCE_PORTAL) else p63 then
        return "On Cooldown"
    end

    return "Connect"
end

function self.hideExitPortalExceptParticleAndBeam(p64, p65) -- line: 1015
    print(" client hide exit portal")

    if p65.model then
        p64:recursiveHideMeshParts(p65.model)
    end
end

function self.recursiveHideMeshParts(p66, p67) -- line: 1021
    for v108, child in (p67:GetChildren()) do
        local _ = v108 - 1

        if child:IsA("MeshPart") then
            child.Transparency = 1
        end

        p66:recursiveHideMeshParts(child)
    end
end

KnitClient.CreateController(self.new())

return nil
