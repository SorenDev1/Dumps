-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, MathExtras, RandomUtil, AudioManager = out.AudioCategory, out.MathExtras, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutQuad, InQuad, Linear = v2.InOutQuad, v2.InQuad, v2.Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local CharacterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "character", "character-util").CharacterUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local VoidWalkerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "void-walker", "void-walker-kit-balance").VoidWalkerKitBalance
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local VoidWalkerRewindUI = RuntimeLib.import(script, script.Parent, "ui", "void-walker-kit-rewind-ui").VoidWalkerRewindUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "VoidWalkerKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 51
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 55
    -- upvalues: Maid (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.VOID_WALKER, {
        sounds = {
            GameSound.VOID_WALKER_PORTAL_OPEN_1,
            GameSound.VOID_WALKER_PORTAL_OPEN_2,
            GameSound.VOID_WALKER_PORTAL_OPEN_3,
            GameSound.VOID_WALKER_PORTAL_CLOSE_1,
            GameSound.VOID_WALKER_PORTAL_CLOSE_2,
            GameSound.VOID_WALKER_PORTAL_CLOSE_3,
            GameSound.VOID_WALKER_WEE_1,
            GameSound.VOID_WALKER_HEHE,
            GameSound.VOID_WALKER_LAUGH,
            GameSound.VOID_WALKER_WOOHOO,
            GameSound.VOID_WALKER_GIGGLE,
            GameSound.VOID_WALKER_WEE_2,
            GameSound.VOID_WALKER_UHH,
            GameSound.VOID_WALKER_SASSY_LAUGH,
            GameSound.VOID_WALKER_WOOP
        },
        imageIds = {},
        animations = {}
    })
    p1.Name = "VoidWalkerKitController"
    p1.mostRecentMovementDirection = Vector3.new(0, 0, 1)
    p1.playerBeamMap = {}
    p1.playerBeamDestinationMap = {}
    p1.playerBeamOriginOverrideMap = {}
    p1.warpDataMap = {}
    p1.playerWarpDataMap = {}
    p1.rewindUIMaid = Maid.new()
    p1.rewindAbilityMaid = Maid.new()
    p1.portalOpenSounds = {
        GameSound.VOID_WALKER_PORTAL_OPEN_1,
        GameSound.VOID_WALKER_PORTAL_OPEN_2,
        GameSound.VOID_WALKER_PORTAL_OPEN_3
    }
    p1.portalCloseSounds = {
        GameSound.VOID_WALKER_PORTAL_CLOSE_1,
        GameSound.VOID_WALKER_PORTAL_CLOSE_2,
        GameSound.VOID_WALKER_PORTAL_CLOSE_3
    }
    p1.harlequinWarpSounds = {
        GameSound.VOID_WALKER_LAUGH,
        GameSound.VOID_WALKER_WOOHOO,
        GameSound.VOID_WALKER_WOOP
    }
    p1.harlequinRewindSounds = {
        GameSound.VOID_WALKER_HEHE,
        GameSound.VOID_WALKER_GIGGLE
    }
    p1.portals = {}
    p1.portalVisualData = {}
end

function self.KnitStart(p2) -- line: 77
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 80
    -- upvalues: KnitClient (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), AbilityId (copy), EntityUtil (copy), VoidWalkerKitBalance (copy)
    p4:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p5) -- line: 82
        -- upvalues: AbilityId (copy), EntityUtil (copy)
        if p5.ability ~= AbilityId.VOID_WALKER_WARP and p5.ability ~= AbilityId.VOID_WALKER_REWIND then
            return
        end

        local v5 = EntityUtil:getEntity(p5.userCharacter)

        if not (if v5 == nil then v5 else v5:isAlive()) then
            p5:setCancelled(true)

            return nil
        end

        if not v5:getInstance() then
            p5:setCancelled(true)
        end
    end))
    p4:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 109
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy), VoidWalkerKitBalance (copy)
        if not VoidWalkerKitBalance.WARP_USES_CAMERA_DIRECTION then
            local v6 = not p3.humanoid

            if not v6 then
                local humanoid = p3.humanoid

                if humanoid ~= nil then
                    humanoid = humanoid.Parent
                end

                v6 = humanoid == nil
            end

            if v6 then
                local Character = Players.LocalPlayer.Character

                p3.humanoid = if Character ~= nil then Character:FindFirstChildOfClass("Humanoid") else Character

                if not p3.humanoid then
                    return nil
                end
            end

            local MoveDirection = p3.humanoid.MoveDirection

            if MoveDirection and MoveDirection.Magnitude > 0.2 then
                p3.mostRecentMovementDirection = MoveDirection
            end
        end

        for v7, _ in p3.playerBeamDestinationMap do
            p3:updateBeamPosition(v7)
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local v8 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0

        if Character and v8 then
            for v9, v10 in p3.portals do
                local _ = v9 - 1

                if v10 ~= nil and v10.Parent ~= nil and v10.PrimaryPart then
                    p3:checkPortalVisibility(v10, Character.Position)
                end
            end
        end
    end))
end

function self.onKitLocalDeactivated(_) -- line: 172
end

function self.onKitReplicationActivated(p8, _) -- line: 174
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Workspace (copy), CharacterUtil (copy), BedwarsKitSkin (copy), default2 (copy)
    default2.Client:Get("VoidWalker_UseWarpAbility"):Connect(function(p10) -- line: 175
        -- upvalues: p8 (copy)
        p8:useWarpAbility(p10.player, p10.uuid, p10.startPosition, p10.endPosition, p10.warpStartTime, p10.warpEndTime)
    end)
    default2.Client:Get("VoidWalker_DisableRewind"):Connect(function(p11) -- line: 178
        -- upvalues: p8 (copy)
        local v11 = p8.warpDataMap[p11.uuid]

        if not v11 then
            return nil
        end

        v11.maid:DoCleaning()
    end)
    default2.Client:Get("VoidWalker_CleanupRewind"):Connect(function(p12) -- line: 187
        -- upvalues: p8 (copy)
        p8:cleanupRewind(p12.player)
    end)
    default2.Client:Get("VoidWalker_Rewind"):Connect(function(p13) -- line: 190
        -- upvalues: p8 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Workspace (copy), CharacterUtil (copy), BedwarsKitSkin (copy)
        local v12 = CharacterUtil.getPlayerCameraFocusPosition(p13.player) or p13.startPosition
        local v13 = CharacterUtil.getPlayerCameraFocusOffsetHeight(p13.player)

        if v13 == nil then
            v13 = 0
        end

        local v14 = p13.endPosition + Vector3.new(0, v13, 0)
        local v15 = p13.endTime - Workspace:GetServerTimeNow()

        if v15 <= 0 then
            v15 = 0.5
        end

        task.delay(v15, function() -- line: 205
            -- upvalues: p13 (copy), p8 (copy)
            for _, v16 in p8.warpDataMap do
                if v16.player == p13.player then
                    v16.maid:DoCleaning()
                    p8.warpDataMap[v16.uuid] = nil
                    p8.playerWarpDataMap[p13.player] = nil
                end
            end
        end)
        p8:cleanupRewind(p13.player)
        p8:createPortal(v12, 0.5, true, p8:getPlayerSkin(p13.player))
        p8:teleportPlayer(p13.player, v12, v14, v15, true)
        p8:playPortalOpenSound(v12, p8:getPlayerSkin(p13.player))

        if p8:getPlayerSkin(p13.player) ~= BedwarsKitSkin.VOID_WALKER_HARLEQUIN then
            return
        end

        local v17 = RandomUtil.fromList(unpack(p8.harlequinRewindSounds))

        AudioManager:playAudio(v17, {
            position = v12,
            category = AudioCategory.EFFECTS
        })
        AudioManager:playAudio(v17, {
            position = v14,
            category = AudioCategory.EFFECTS
        })
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 243
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 245
end

function self.onAbilityUsed(p18, _, p20) -- line: 247
    -- upvalues: Players (copy), Workspace (copy), AbilityId (copy), EntityUtil (copy), BedwarsKit (copy), VoidWalkerKitBalance (copy), default2 (copy), GameWorldUtil (copy), isUsingKit (copy)
    local v18 = EntityUtil:getPlayerFromEntityInstance(p20.userCharacter)

    if not v18 or v18 ~= Players.LocalPlayer or not isUsingKit(v18, BedwarsKit.VOID_WALKER) then
        return nil
    end

    local Character = v18.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    if p20.ability ~= AbilityId.VOID_WALKER_WARP then
        return
    end

    local WARP_USES_CAMERA_DIRECTION = VoidWalkerKitBalance.WARP_USES_CAMERA_DIRECTION
    local LookVector, v19, Unit

    if WARP_USES_CAMERA_DIRECTION then
        local CurrentCamera = Workspace.CurrentCamera

        if not CurrentCamera then
            return nil
        end

        LookVector = CurrentCamera.CFrame.LookVector

        if not LookVector then
            return nil
        end

        v19 = LookVector.Magnitude == 0
    else
        local mostRecentMovementDirection = p18.mostRecentMovementDirection

        Unit = Vector3.new(mostRecentMovementDirection.X, 0, mostRecentMovementDirection.Z).Unit
    end

    if (not WARP_USES_CAMERA_DIRECTION or v19) and WARP_USES_CAMERA_DIRECTION then
        return nil
    end

    if not WARP_USES_CAMERA_DIRECTION then
        LookVector = Unit
    end

    local Unit2 = LookVector.Unit
    local v20 = Character + Unit2 * VoidWalkerKitBalance.WARP_DISTANCE
    local v21 = GameWorldUtil.raycastWithOnlyWorldCollision(Character, Unit2, VoidWalkerKitBalance.WARP_DISTANCE)

    if v21 then
        v20 = v21.Position
    end

    default2.Client:Get("VoidWalker_ClientUsedWarpAbility"):SendToServer({
        clientStartPosition = Character,
        direction = Unit2,
        clientDestinationPosition = v20
    })
end

function self.useWarpAbility(p21, p22, p23, p24, p25, p26, p27) -- line: 336
    -- upvalues: Flamework (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), Workspace (copy), AbilityId (copy), CharacterUtil (copy), BedwarsKitSkin (copy), VoidWalkerKitBalance (copy), BedwarsImageId (copy), VoidWalkerRewindUI (copy)
    task.spawn(function() -- line: 337
        -- upvalues: p21 (copy), p22 (copy), p23 (copy), p24 (copy), p25 (copy), p26 (copy), p27 (copy), Flamework (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), Workspace (copy), AbilityId (copy), CharacterUtil (copy), BedwarsKitSkin (copy), VoidWalkerKitBalance (copy), BedwarsImageId (copy), VoidWalkerRewindUI (copy)
        if p22 == Players.LocalPlayer then
            if p21.rewindUIMaid then
                p21.rewindUIMaid:DoCleaning()
            end

            p21.rewindUIMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(VoidWalkerRewindUI, {
                HideOnComplete = true,
                Size = UDim2.fromScale(0.3, 0.03),
                StartTime = p26,
                EndTime = p27 + VoidWalkerKitBalance.REWIND_AVAILABILITY_DURATION,
                ProgressBarConfig = {
                    Flip = true,
                    GradientRotation = 0,
                    BarGradient = ColorSequence.new(Color3.fromRGB(153, 38, 199), Color3.fromRGB(99, 232, 255))
                }
            }))
        end

        local Character = p22.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local v22 = p27 - Workspace:GetServerTimeNow()
        local v23 = CharacterUtil.getPlayerCameraFocusPosition(p22) or p24
        local v24 = CharacterUtil.getPlayerCameraFocusOffsetHeight(p22)

        if v24 == nil then
            v24 = 0
        end

        local v25 = p25 + Vector3.new(0, v24, 0)

        for _, v26 in p21.warpDataMap do
            if v26.player == p22 then
                v26.maid:DoCleaning()
                p21.warpDataMap[v26.uuid] = nil
            end
        end

        local v27 = if VoidWalkerKitBalance.WARP_CREATES_FIRST_PORTAL then p21:createPortal(v23, 0.5, true, p21:getPlayerSkin(p22)) else nil

        if v27 ~= nil then
            table.insert(p21.portals, v27)

            if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
                p21:setPortalHiddenState(v27, true)
            end
        end

        local v29 = p21:createPortal(v25, math.max(1, p27 - Workspace:GetServerTimeNow() + VoidWalkerKitBalance.REWIND_AVAILABILITY_DURATION), false, p21:getPlayerSkin(p22))

        if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
            p21:setPortalHiddenState(v29, true)
        end

        table.insert(p21.portals, v29)

        local v30 = Maid.new()
        local t4 = {
            rewindTrail = nil,
            rewindTrailMaid = nil,
            uuid = p23,
            player = p22,
            portal1 = v27,
            portal2 = v29,
            maid = v30,
            rewindPoints = { p25 },
            nextRewindPointCaptureTime = time() + v22 + 0.1
        }

        p21.warpDataMap[p23] = t4
        p21.playerWarpDataMap[p22] = t4

        if p21:getPlayerSkin(p22) == BedwarsKitSkin.VOID_WALKER_HARLEQUIN then
            local v31 = RandomUtil.fromList(unpack(p21.harlequinWarpSounds))

            AudioManager:playAudio(v31, {
                position = v23,
                category = AudioCategory.EFFECTS
            })
            AudioManager:playAudio(v31, {
                position = v25,
                category = AudioCategory.EFFECTS
            })
        end

        if Character then
            Character.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        end

        v30:GiveTask(function() -- line: 448
            -- upvalues: v25 (copy), v27 (copy), v29 (copy), v23 (copy), p21 (copy), p22 (copy)
            local v32

            if v27 then
                local v33 = v27

                if v27 ~= nil then
                    v33 = v27.Parent
                end

                v32 = v33 ~= nil
            else
                v32 = v27
            end

            if v32 then
                p21:playPortalCloseSound(v23, p21:getPlayerSkin(p22))
                v27:Destroy()

                local v34 = (table.find(p21.portals, v27) or 0) - 1

                if v34 > -1 then
                    table.remove(p21.portals, v34 + 1)
                end
            end

            local v35

            if v29 then
                local v36 = v29

                if v29 ~= nil then
                    v36 = v29.Parent
                end

                v35 = v36 ~= nil
            else
                v35 = v29
            end

            if not v35 then
                return
            end

            p21:playPortalCloseSound(v25, p21:getPlayerSkin(p22))
            v29:Destroy()

            local v37 = (table.find(p21.portals, v29) or 0) - 1

            if v37 > -1 then
                table.remove(p21.portals, v37 + 1)
            end
        end)
        p21:disablePlayerBeam(p22)
        p21:teleportPlayer(p22, v23, v25, v22)
        task.delay(v22, function() -- line: 487
            -- upvalues: v24 (ref), p21 (copy), p22 (copy), p25 (copy), Flamework (copy), Players (copy), AbilityId (copy), BedwarsImageId (copy)
            local v38 = p21:getPlayerBeam(p22)

            p21.playerBeamDestinationMap[p22] = p25 + Vector3.new(0, v24, 0)
            p21:updateBeamPosition(p22)
            p21:enableBeam(v38)

            if p22 == Players.LocalPlayer then
                if p21.rewindAbilityMaid then
                    p21.rewindAbilityMaid:DoCleaning()
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.VOID_WALKER_REWIND, {
                    abilityType = "KitSecondary",
                    abilityButton = {
                        icon = BedwarsImageId.VOID_WALKER_REWIND_ICON
                    }
                }):andThen(function(p28) -- line: 510
                    -- upvalues: p21 (copy)
                    p21.rewindAbilityMaid:GiveTask(p28)
                end)
            end
        end)
        task.delay(p27 - Workspace:GetServerTimeNow() + VoidWalkerKitBalance.REWIND_AVAILABILITY_DURATION, function() -- line: 521
            -- upvalues: p21 (copy), p22 (copy), p23 (copy), Players (copy)
            local v39 = p21.playerWarpDataMap[p22]

            if not v39 or v39.uuid ~= p23 then
                return
            end

            p21:disablePlayerBeam(p22)

            if v39.rewindTrailMaid then
                v39.rewindTrailMaid:DoCleaning()
            end

            if p22 == Players.LocalPlayer and p21.rewindAbilityMaid then
                p21.rewindAbilityMaid:DoCleaning()
            end

            p21.playerWarpDataMap[p22] = nil
        end)
    end)
end

function self.createPortal(p29, p30, p31, p32, p33) -- line: 544
    -- upvalues: MathExtras (copy), InQuad (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), CFrameUtil (copy), BedwarsKitSkin (copy)
    local v40 = p33 == BedwarsKitSkin.VOID_WALKER_HARLEQUIN
    local clone = if p32 then if v40 then ReplicatedStorage.Assets.Misc.VoidWalker_Harlequin_Portal_Spirit:Clone() else ReplicatedStorage.Assets.Misc.VoidWalker_Portal_Spirit:Clone() elseif v40 then ReplicatedStorage.Assets.Misc.VoidWalker_Harlequin_Portal_Void:Clone() else ReplicatedStorage.Assets.Misc.VoidWalker_Portal_Void:Clone()

    clone:PivotTo(CFrame.new(p30))
    CFrameUtil.billboardToCameraOnlyOnYAxis(clone, 90)
    clone:ScaleTo(0.01)
    clone.Parent = Workspace
    task.spawn(function() -- line: 552
        -- upvalues: p29 (copy), p30 (copy), p31 (copy), p33 (copy), clone (copy), MathExtras (copy), InQuad (copy), RunService (copy), default (copy), CFrameUtil (copy)
        p29:playPortalOpenSound(p30, p33)

        local connection

        connection = RunService.Heartbeat:Connect(function(_) -- line: 557
            -- upvalues: connection (ref), clone (copy), CFrameUtil (copy)
            if not clone or clone.Parent == nil then
                if connection.Connected then
                    connection:Disconnect()
                end
            else
                CFrameUtil.billboardToCameraOnlyOnYAxis(clone, 90)
            end
        end)
        default(0.2, InQuad, function(p35) -- line: 567
            -- upvalues: clone (copy), MathExtras (copy)
            if not clone or clone.Parent == nil then
                return nil
            end

            clone:ScaleTo((MathExtras:lerp(0.01, 1, p35)))
        end, 0, 1)
        task.delay(p31, function() -- line: 575
            -- upvalues: connection (ref), p29 (copy), p30 (copy), p33 (copy), clone (copy), MathExtras (copy), InQuad (copy), default (copy)
            if not clone or clone.Parent == nil then
                return nil
            else
                p29:playPortalCloseSound(p30, p33)
                default(0.2, InQuad, function(p36) -- line: 581
                    -- upvalues: clone (copy), MathExtras (copy)
                    if not clone or clone.Parent == nil then
                        return nil
                    end

                    clone:ScaleTo((MathExtras:lerp(1, 0.01, p36)))
                end, 0, 1):Wait()

                if connection.Connected then
                    connection:Disconnect()
                end
            end

            if clone and clone.Parent ~= nil then
                clone:Destroy()
            end

            local v44 = (table.find(p29.portals, clone) or 0) - 1

            if v44 > -1 then
                table.remove(p29.portals, v44 + 1)
            end
        end)
    end)

    return clone
end

function self.teleportPlayer(p37, p38, p39, p40, p41, p42) -- line: 605
    -- upvalues: InOutQuad (copy), Linear (copy), make (copy), Players (copy), Workspace (copy), default (copy), ClientStore (copy), CharacterUtil (copy)
    local v45 = p42

    if p42 == nil then
        v45 = false
    end

    task.spawn(function() -- line: 609
        -- upvalues: v45 (ref), p37 (copy), p38 (copy), p39 (copy), p40 (copy), p41 (copy), InOutQuad (copy), Linear (copy), make (copy), Players (copy), Workspace (copy), default (copy), ClientStore (copy), CharacterUtil (copy)
        local v46 = make("Part", {
            Size = Vector3.new(1, 1, 1),
            Anchored = true,
            CanCollide = false,
            Transparency = 1,
            CFrame = CFrame.new(p39),
            Parent = Workspace
        })

        p37.playerBeamOriginOverrideMap[p38] = v46
        p37.playerBeamOriginOverrideMap[p38] = v46

        if p38 == Players.LocalPlayer then
            local CurrentCamera = Workspace.CurrentCamera

            if v46 and CurrentCamera then
                CurrentCamera.CameraSubject = v46
            end

            ClientStore:dispatch({
                type = "UnequipItemInHand",
                equip = false
            })
        end

        default(p41, Linear, function(p43) -- line: 640
            -- upvalues: v46 (copy), p39 (copy), p40 (copy)
            v46:PivotTo(CFrame.new(p39):Lerp(CFrame.new(p40), p43))
        end):Wait()

        if p38 == Players.LocalPlayer then
            ClientStore:dispatch({
                type = "UnequipItemInHand",
                equip = true
            })

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:FindFirstChildOfClass("Humanoid")
            end

            if if Character == nil then Character else Character.RootPart then
                local v47 = CFrame.new(v46.Position)
                local v48
                local Character2 = Character

                v48 = default(0.2, InOutQuad, function(p44) -- line: 662
                    -- upvalues: v46 (copy), v47 (copy), v48 (ref), Character2 (copy), CharacterUtil (copy)
                    local v49 = Character2

                    if Character2 ~= nil then
                        v49 = Character2.RootPart
                    end

                    if not v49 then
                        v48:Cancel()

                        return nil
                    end

                    local v50 = CharacterUtil.getHumanoidCameraFocusPosition(Character2)

                    if not v50 then
                        return nil
                    end

                    v46:PivotTo(v47:Lerp(CFrame.new(v50), p44))
                end):Wait()
                Workspace.CurrentCamera.CameraSubject = Character
            end
        end

        v46:Destroy()
        p37.playerBeamOriginOverrideMap[p38] = nil

        if v45 then
            p37:disablePlayerBeam(p38)
        end
    end)
end

function self.getPlayerBeam(p45, p46) -- line: 692
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local v52 = p45.playerBeamMap[p46]

    if v52 and v52.Parent ~= nil then
        return v52
    end

    local clone = ReplicatedStorage.Assets.Misc.VoidWalker_Beam:Clone()

    clone.Parent = Workspace
    p45.playerBeamMap[p46] = clone

    return clone
end

function self.enableBeam(_, p48) -- line: 708
    local Descendants = p48:GetDescendants()

    local function v53(p49) -- line: 710
        return p49:IsA("Beam")
    end

    local t5 = {}
    local n1 = 0

    for v54, v55 in Descendants do
        local _ = v54 - 1

        if v55:IsA("Beam") == true then
            n1 += 1
            t5[n1] = v55
        end
    end

    for _, v56 in t5 do
        v56.Enabled = true
    end
end

function self.disableBeam(_, p51) -- line: 728
    local Descendants = p51:GetDescendants()

    local function v57(p52) -- line: 730
        return p52:IsA("Beam")
    end

    local t6 = {}
    local n2 = 0

    for v58, v59 in Descendants do
        local _ = v58 - 1

        if v59:IsA("Beam") == true then
            n2 += 1
            t6[n2] = v59
        end
    end

    for _, v60 in t6 do
        v60.Enabled = false
    end
end

function self.enablePlayerBeam(p53, p54) -- line: 748
    local v61 = p53.playerBeamMap[p54]

    if not v61 then
        return nil
    end

    p53:enableBeam(v61)
end

function self.disablePlayerBeam(p55, p56) -- line: 757
    local v62 = p55.playerBeamMap[p56]

    if not v62 then
        return nil
    end

    p55:disableBeam(v62)
end

function self.deleteBeamDestination(p57, p58) -- line: 766
    p57.playerBeamDestinationMap[p58] = nil
end

function self.updateBeamPosition(p59, p60) -- line: 771
    -- upvalues: CharacterUtil (copy)
    local v63 = p59.playerBeamMap[p60]

    if not v63 then
        return nil
    end

    local v64 = p59.playerBeamDestinationMap[p60]

    if not v64 then
        return nil
    end

    local v65 = p59.playerBeamOriginOverrideMap[p60]
    local v66

    if not v65 or v65.Parent == nil then
        v66 = p60.Character

        if v66 ~= nil then
            v66 = v66.PrimaryPart

            if v66 ~= nil then
                v66 = v66.Position
            end
        end
    else
        v66 = p59.playerBeamOriginOverrideMap[p60]

        if v66 ~= nil then
            v66 = v66.Position - Vector3.new(0, CharacterUtil.getPlayerCameraFocusOffsetHeight(p60), 0)
        end
    end

    if not v66 then
        return nil
    end

    v63.BeamPoint1:PivotTo(CFrame.new(v66))
    v63.BeamPoint2:PivotTo(CFrame.new(v64))
end

function self.destroyAllPortalsForPlayer(p61, p62) -- line: 814
    -- upvalues: v1 (copy)
    local v68 = v1.values(p61.warpDataMap)
    local t7 = {}
    local n3 = 0

    for v69, v70 in v68 do
        local _ = v69 - 1

        if v70.player == p62 == true then
            n3 += 1
            t7[n3] = v70
        end
    end

    for _, v71 in t7 do
        v71.maid:DoCleaning()
        p61.warpDataMap[v71.uuid] = nil
    end
end

function self.playPortalOpenSound(p63, p64, _) -- line: 837
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy)
    AudioManager:playAudio(RandomUtil.fromList(unpack(p63.portalOpenSounds)), {
        position = p64,
        category = AudioCategory.EFFECTS
    })
end

function self.playPortalCloseSound(p66, p67, _) -- line: 844
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy)
    AudioManager:playAudio(RandomUtil.fromList(unpack(p66.portalCloseSounds)), {
        position = p67,
        category = AudioCategory.EFFECTS
    })
end

function self.checkPortalVisibility(p69, p70, p71) -- line: 851
    if not p70.PrimaryPart then
        return nil
    end

    local v74 = p69.portalVisualData[p70]

    if v74 == nil then
        v74 = {
            isHidden = false
        }
        p69.portalVisualData[p70] = v74
    end

    local Magnitude = (p70.PrimaryPart.Position - p71).Magnitude

    if Magnitude < 10 and not v74.isHidden then
        v74.isHidden = true
        p69:setPortalHiddenState(p70, true)
    elseif Magnitude >= 10 and v74.isHidden then
        v74.isHidden = false
        p69:setPortalHiddenState(p70, false)
    end
end

function self.setPortalHiddenState(_, p73, p74) -- line: 878
    if p74 then
        local Descendants = p73:GetDescendants()

        local function v75(p75) -- line: 881
            if p75:IsA("MeshPart") then
                p75.Transparency = 0.8
            elseif p75:IsA("Decal") then
                p75.Transparency = 1
            elseif p75:IsA("ParticleEmitter") or p75:IsA("Beam") then
                p75.Enabled = false
            end
        end

        for v76, v77 in Descendants do
            v75(v77, v76 - 1, Descendants)
        end
    else
        local Descendants = p73:GetDescendants()

        local function v78(p76) -- line: 906
            if p76:IsA("MeshPart") then
                p76.Transparency = 0
            elseif p76:IsA("Decal") then
                p76.Transparency = 0.65
            elseif p76:IsA("ParticleEmitter") or p76:IsA("Beam") then
                p76.Enabled = true
            end
        end

        for v79, v80 in Descendants do
            v78(v80, v79 - 1, Descendants)
        end
    end
end

function self.cleanupRewind(p77, p78) -- line: 931
    -- upvalues: Players (copy)
    p77:disablePlayerBeam(p78)

    if p78 == Players.LocalPlayer then
        if p77.rewindAbilityMaid then
            p77.rewindAbilityMaid:DoCleaning()
        end

        if p77.rewindUIMaid then
            p77.rewindUIMaid:DoCleaning()
        end
    end

    p77.playerWarpDataMap[p78] = nil
end

function self.getPlayerSkin(_, p80) -- line: 946
    -- upvalues: KnitClient (copy)
    if p80.Character then
        return KnitClient.Controllers.KitSkinController:getKitSkin(p80.Character)
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
