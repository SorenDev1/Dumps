-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, ConstantManager, GameQueryUtil = out.AudioCategory, out.AnimationUtil, out.ConstantManager, out.GameQueryUtil
local MathExtras, AudioManager = out.MathExtras, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local AirbenderKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "airbender", "airbender-kit-balance").AirbenderKitBalance
local AirbenderKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "airbender", "airbender-kit-util").AirbenderKitUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local v1 = ConstantManager.registerConstants(script, {
    groundForceMultiplier = AirbenderKitBalance.GROUND_FORCE_MULTIPLIER,
    airForceMultiplier = AirbenderKitBalance.AIR_FORCE_MULTIPLIER
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "AirbenderKitController"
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
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.AIRBENDER)
    p1.Name = "AirbenderKitController"
    p1.tornadoes = {}
    p1.tornadoesLocalPlayerIsIn = {}
end

function self.KnitStart(p2) -- line: 61
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 64
end

function self.onKitLocalDeactivated(_) -- line: 66
end

function self.onKitReplicationActivated(p6, p7) -- line: 68
    -- upvalues: GameQueryUtil (copy), SyncEventPriority (copy), CollectionService (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), EntityUtil (copy), default2 (copy), StatusEffectType (copy), StatusEffectUtil (copy), v1 (copy)
    p7:GiveTask(default2.Client:Get("Airbender_PlayerEnteredTornado"):Connect(function(p8) -- line: 69
        -- upvalues: p6 (copy), Players (copy)
        if p8.player ~= Players.LocalPlayer then
            return nil
        end

        local v4 = p6:getTornadoData(p8.tornadoUUID)

        if not v4 or not v4.alive then
            return nil
        end

        local v5

        for v6, v7 in p6.tornadoesLocalPlayerIsIn do
            local _ = v6 - 1

            if v7.uuid == v4.uuid == true then
                v5 = v7
                break
            end

            v5 = nil
        end

        if v5 then
            return nil
        end

        table.insert(p6.tornadoesLocalPlayerIsIn, v4)

        if p6.vectorForce ~= nil and p6.vectorForce.Parent ~= nil and not p6.vectorForce.Enabled then
            p6.vectorForce.Enabled = true
        end

        local v8 = p6.vectorForce == nil

        if not v8 then
            local vectorForce = p6.vectorForce

            if vectorForce ~= nil then
                vectorForce = vectorForce.Parent
            end

            v8 = vectorForce == nil
        end

        if v8 then
            p6:createVectorForce()
        end
    end))
    p7:GiveTask(default2.Client:Get("Airbender_PlayerExitedTornado"):Connect(function(p9) -- line: 130
        -- upvalues: p6 (copy), Players (copy)
        if p9.player ~= Players.LocalPlayer then
            return nil
        end

        local tornadoesLocalPlayerIsIn = p6.tornadoesLocalPlayerIsIn
        local t4 = {}
        local n1 = 0

        for v9, v10 in tornadoesLocalPlayerIsIn do
            local _ = v9 - 1

            if v10.uuid ~= p9.tornadoUUID == true then
                n1 += 1
                t4[n1] = v10
            end
        end

        p6.tornadoesLocalPlayerIsIn = t4

        if #p6.tornadoesLocalPlayerIsIn == 0 and p6.vectorForce then
            p6.vectorForce.Enabled = false
            p6.vectorForce.Force = Vector3.new(0, 0, 0)
        end
    end))
    p7:GiveTask(default2.Client:Get("Airbender_PlayerExitAllTornadoes"):Connect(function() -- line: 160
        -- upvalues: p6 (copy)
        p6.tornadoesLocalPlayerIsIn = {}

        if p6.vectorForce then
            p6.vectorForce.Enabled = false
            p6.vectorForce.Force = Vector3.new(0, 0, 0)
        end
    end))
    p7:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 171
        -- upvalues: p6 (copy), Players (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy), v1 (copy)
        if #p6.tornadoesLocalPlayerIsIn == 0 or not p6.vectorForce then
            return nil
        end

        local v11 = EntityUtil:getLocalPlayerEntity()

        if v11 and StatusEffectUtil:isActive(v11:getInstance(), StatusEffectType.WEAK_ARMOR) then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return nil
        end

        local v12 = p6:getLocalHumanoid()

        if v12 ~= nil then
            v12 = v12:GetState()
        end

        if not v12 then
            return nil
        end

        local v13 = p6.tornadoesLocalPlayerIsIn[1]
        local v15 = (Vector3.new(v13.currentPosition.X, 0, v13.currentPosition.Z) - Vector3.new(Character.Position.X, 0, Character.Position.Z)).Unit * (if v12 == Enum.HumanoidStateType.Running or v12 == Enum.HumanoidStateType.Landed then v1.groundForceMultiplier else v1.airForceMultiplier) * Character.AssemblyMass

        p6.vectorForce.Force = v15
    end))
    p7:GiveTask(default2.Client:Get("Airbender_UseTornadoFromServer"):Connect(function(p11) -- line: 213
        -- upvalues: p6 (copy)
        task.spawn(function() -- line: 214
            -- upvalues: p11 (copy), p6 (copy)
            p6:playerUsedTornado(p11.tornadoData)
        end)
    end))
    p7:GiveTask(default2.Client:Get("Airbender_EndTornadoFromServer"):Connect(function(p12) -- line: 218
        -- upvalues: p6 (copy)
        local v16 = p6:getTornadoData(p12.tornadoData.uuid)

        if v16 then
            v16.maid:DoCleaning()
        end

        local tornadoesLocalPlayerIsIn = p6.tornadoesLocalPlayerIsIn
        local t5 = {}
        local n2 = 0

        for v17, v18 in tornadoesLocalPlayerIsIn do
            local _ = v17 - 1

            if v18.uuid ~= p12.tornadoData.uuid == true then
                n2 += 1
                t5[n2] = v18
            end
        end

        p6.tornadoesLocalPlayerIsIn = t5

        local tornadoes = p6.tornadoes
        local t6 = {}
        local n3 = 0

        for v19, v20 in tornadoes do
            local _ = v19 - 1

            if v20.uuid ~= p12.tornadoData.uuid == true then
                n3 += 1
                t6[n3] = v20
            end
        end

        p6.tornadoes = t6

        if #p6.tornadoesLocalPlayerIsIn == 0 and p6.vectorForce then
            p6.vectorForce.Enabled = false
            p6.vectorForce.Force = Vector3.new(0, 0, 0)
        end
    end))
    p7:GiveTask(ClientSyncEvents.ProjectileHit:setPriority(SyncEventPriority.HIGHEST):connect(function(p13) -- line: 265
        if p13:isCancelled() then
            return nil
        end

        local part = p13.hitData.part

        if part then
            local shooter = p13.shooter

            if shooter ~= nil then
                shooter = shooter:getPlayer()
            end

            if shooter then
                local Team = shooter.Team

                if Team ~= nil then
                    Team = Team.Name
                end

                local TornadoTeam = part:GetAttribute("TornadoTeam")

                if TornadoTeam ~= "" and TornadoTeam then
                    if Team == TornadoTeam then
                        p13:setCancelled(true)
                    end

                    return
                end
            end
        end

        return nil
    end))
    p7:GiveTask(CollectionService:GetInstanceAddedSignal("airbender-tornado-collider"):Connect(function(p14) -- line: 295
        -- upvalues: GameQueryUtil (copy), Players (copy)
        local TornadoTeam = p14:GetAttribute("TornadoTeam")
        local Team, v21

        if TornadoTeam == "" then
            v21 = true
        elseif TornadoTeam then
            Team = Players.LocalPlayer.Team

            if Team ~= nil then
                Team = Team.Name
            end

            v21 = false
        else
            v21 = true
        end

        if v21 then
            return nil
        end

        if Team ~= "" and Team then
            if TornadoTeam == Team then
                GameQueryUtil:setQueryIgnored(p14, true)
            end

            return
        end

        return nil
    end))
end

function self.onKitReplicationDeactivated(p15) -- line: 314
    local tornadoes = p15.tornadoes

    local function v22(p16) -- line: 316
        if p16.alive then
            p16.maid:DoCleaning()
        end
    end

    for v23, v24 in tornadoes do
        local _ = v23 - 1

        if v24.alive then
            v24.maid:DoCleaning()
        end
    end

    p15.tornadoes = {}
    p15.tornadoesLocalPlayerIsIn = {}

    local vectorForce = p15.vectorForce

    if vectorForce ~= nil then
        vectorForce:Destroy()
    end

    p15.vectorForce = nil

    local vectorForceAttachment = p15.vectorForceAttachment

    if vectorForceAttachment ~= nil then
        vectorForceAttachment:Destroy()
    end

    p15.vectorForceAttachment = nil
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 337
end

function self.onAbilityUsed(_, p21, p22) -- line: 339
    -- upvalues: Players (copy), Workspace (copy), AbilityId (copy), default2 (copy)
    if p21 ~= Players.LocalPlayer.Character then
        return nil
    end

    if p22.ability ~= AbilityId.AIRBENDER_MOVING_TORNADO then
        return
    end

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame.LookVector
    end

    if not CurrentCamera then
        return nil
    end

    local Unit = Vector3.new(CurrentCamera.X, 0, CurrentCamera.Z).Unit

    default2.Client:Get("Airbender_RequestMovingTornado"):SendToServer({
        direction = Unit
    })
end

function self.getLocalHumanoid(p23) -- line: 360
    -- upvalues: Players (copy)
    if p23.localHumanoid and p23.localHumanoid.Parent ~= nil then
        return p23.localHumanoid
    end

    local Character = Players.LocalPlayer.Character

    p23.localHumanoid = if Character ~= nil then Character:FindFirstChildOfClass("Humanoid") else Character

    return p23.localHumanoid
end

function self.playerUsedTornado(p24, p25) -- line: 371
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), MathExtras (copy), AudioManager (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), CFrameUtil (copy), BedwarsKitSkin (copy), AirbenderKitBalance (copy), AirbenderKitUtil (copy), default2 (copy), GameSound (copy)
    local owner = p25.owner

    if not owner then
        return nil
    end

    local Character = owner.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v25 = Maid.new()

    p25.maid = v25
    v25:GiveTask(function() -- line: 387
        -- upvalues: p25 (copy)
        p25.alive = false
    end)

    if owner == Players.LocalPlayer then
        AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.AIRBENDER_CAST))
    end

    local v27 = Vector3.new(0, AirbenderKitBalance.TORNADO_HEIGHT - 6.5, 0)
    local clone = if p24:getKitSkin(owner) == BedwarsKitSkin.SHARK_RAMIL then ReplicatedStorage.Assets.Misc.Ramil_WaterTornado:Clone() else ReplicatedStorage.Assets.Misc.Airbender_SandTunnel:Clone()
    local n4 = 0

    if owner.Team == Players.LocalPlayer.Team then
        clone.Pivot.Cylinder.TextureID = ""
        clone.Pivot.Inside.TextureID = ""
        clone.Pivot.Outside.TextureID = ""
        n4 = 0.6
    end

    if not p25.isMoving or p25.direction == nil then
        local v28 = Character.Position + v27
        local CharacterPosition = Character.Position

        clone:PivotTo(CFrame.new(v28, CharacterPosition + Vector3.new(0, 1, 0)))
    else
        local v29 = Workspace:GetServerTimeNow() - p25.creationServerTime
        local v30 = p25.startPosition + p25.direction * (AirbenderKitBalance.MOVING_TORNADO_SPEED * v29)

        clone:PivotTo(CFrame.new(v30, v30 + Vector3.new(0, 1, 0)))
    end

    p25.currentPosition = clone.Pivot.Position

    local v32 = AudioManager:playAudioPlayer(if p24:getKitSkin(owner) == BedwarsKitSkin.SHARK_RAMIL then GameSound.SHARK_RAMIL_TORNADO_LOOP else GameSound.AIRBENDER_SANDSTORM_LOOP, {
        looped = true,
        volumeMultiplier = 0,
        position = clone.Pivot.Position,
        parent = clone.PrimaryPart,
        category = AudioCategory.EFFECTS
    })
    local v33 = AirbenderKitUtil.getScaleLengthForZoneModel(AirbenderKitBalance.TORNADO_HEIGHT)

    clone.Pivot.Cylinder.Size = Vector3.new(0.01, clone.Pivot.Cylinder.Size.Y * v33, 0.01)
    clone.Pivot.Inside.Size = Vector3.new(0.01, clone.Pivot.Inside.Size.Y * v33, 0.01)
    clone.Pivot.Outside.Size = Vector3.new(0.01, clone.Pivot.Outside.Size.Y * v33, 0.01)
    default(0.35, Linear, function(p26) -- line: 446
        -- upvalues: p24 (copy), p25 (copy), v32 (copy), clone (copy), MathExtras (copy), AirbenderKitBalance (copy)
        p24:setTornadoRadius(clone, (MathExtras:lerp(0.01, if p25.isMoving then AirbenderKitBalance.MOVING_TORNADO_RADIUS else AirbenderKitBalance.TORNADO_RADIUS, p26)))
        v32.Volume = MathExtras:lerp(0, 1, p26)
    end, 0, 1):Play()
    clone.Parent = Workspace

    local v39 = false

    if p25.isMoving then
        v25:GiveTask((default2.Client:Get("Airbender_TornadoStoppedMoving"):Connect(function(p27) -- line: 458
            -- upvalues: v39 (ref), clone (copy)
            v39 = true

            local position, position2 = p27.position, p27.position

            clone:PivotTo(CFrame.new(position, position2 + Vector3.new(0, 1, 0)))
        end)))
    end

    local Pivot = clone:FindFirstChild("Pivot")

    if Pivot ~= nil then
        Pivot = Pivot:FindFirstChild("Inside")

        if Pivot ~= nil then
            Pivot = Pivot:FindFirstChild("RamilShark")
        end
    end

    local n5 = 0
    local v40 = if Pivot == nil then nil else Pivot:GetPivot().Position - clone:GetPivot().Position
    local Transparency = clone.Pivot.Cylinder.Transparency
    local Transparency2 = clone.Pivot.Inside.Transparency
    local Transparency3 = clone.Pivot.Outside.Transparency
    local n6 = 0
    local n7 = 0
    local connection = RunService.Heartbeat:Connect(function(p28) -- line: 494
        -- upvalues: p25 (copy), Character (ref), v25 (copy), v27 (copy), n4 (ref), v39 (ref), Pivot (ref), n5 (ref), v40 (copy), Transparency (copy), Transparency2 (copy), Transparency3 (copy), n6 (ref), n7 (ref), clone (copy), MathExtras (copy), Workspace (copy), CFrameUtil (copy), AirbenderKitBalance (copy)
        if not Character or Character.Parent == nil then
            v25:DoCleaning()

            return nil
        elseif not p25.isMoving or p25.direction == nil then
            local v44 = Character.Position + v27

            clone:PivotTo(CFrame.new(v44, v44 + Vector3.new(0, 1, 0)))
        elseif not v39 then
            local v43 = clone:GetPivot().Position + p25.direction * (AirbenderKitBalance.MOVING_TORNADO_SPEED * p28)

            clone:PivotTo(CFrame.new(v43, v43 + Vector3.new(0, 1, 0)))
        end

        p25.currentPosition = clone:GetPivot().Position
        CFrameUtil.rotateLocalDegrees(clone.Pivot.Cylinder, (Vector3.new(0, AirbenderKitBalance.CYLINDER_SPIN_SPEED * AirbenderKitBalance.SPIN_MULTIPLIER * p28, 0)))
        CFrameUtil.rotateLocalDegrees(clone.Pivot.Inside, (Vector3.new(0, AirbenderKitBalance.INSIDE_SPIN_SPEED * AirbenderKitBalance.SPIN_MULTIPLIER * p28, 0)))
        CFrameUtil.rotateLocalDegrees(clone.Pivot.Outside, (Vector3.new(0, AirbenderKitBalance.OUTSIDE_SPIN_SPEED * AirbenderKitBalance.SPIN_MULTIPLIER * p28, 0)))

        local Magnitude = (clone.Pivot.Position - Workspace.CurrentCamera.CFrame.Position).Magnitude

        n7 += p28

        if n7 > 0.25 then
            n7 = 0

            local v48 = n6

            n6 = MathExtras:rangeMap(Magnitude, {
                AirbenderKitBalance.CAMERA_DISTANCE_FOR_MAX_TRANSPARENCY,
                AirbenderKitBalance.CAMERA_DISTANCE_FOR_NORMAL_TRANSPARENCY
            }, { 0.9, 0 })
            n6 = math.clamp(n6, 0, 0.9)

            if n6 ~= v48 then
                clone.Pivot.Cylinder.Transparency = MathExtras:lerp(Transparency + n4, 1, n6)
                clone.Pivot.Inside.Transparency = MathExtras:lerp(Transparency2 + n4, 1, n6)
                clone.Pivot.Outside.Transparency = MathExtras:lerp(Transparency3 + n4, 1, n6)
            end
        end

        if not (Pivot and v40) then
            return
        end

        local PrimaryPart = Pivot.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart:GetPivot().Position
        end

        n5 += p28

        local v51 = if math.sin(n5 * 2) * 1 < 0 then Vector3.new(0, -1 * p28, 0) else Vector3.new(0, 1 * p28, 0)

        if PrimaryPart then
            CFrameUtil.setPosition(Pivot, PrimaryPart + v51)
        end
    end)

    table.insert(p24.tornadoes, p25)
    v25:GiveTask(function() -- line: 567
        -- upvalues: p24 (copy), p25 (copy), v32 (copy), connection (copy), clone (copy), MathExtras (copy), Linear (copy), default (copy), AirbenderKitBalance (copy)
        task.spawn(function() -- line: 568
            -- upvalues: p24 (copy), p25 (copy), v32 (copy), connection (copy), clone (copy), MathExtras (copy), Linear (copy), default (copy), AirbenderKitBalance (copy)
            default(0.35, Linear, function(p29) -- line: 570
                -- upvalues: p24 (copy), p25 (copy), v32 (copy), clone (copy), MathExtras (copy), AirbenderKitBalance (copy)
                p24:setTornadoRadius(clone, (MathExtras:lerp(if p25.isMoving then AirbenderKitBalance.MOVING_TORNADO_RADIUS else AirbenderKitBalance.TORNADO_RADIUS, 0.01, p29)))
                v32.Volume = MathExtras:lerp(1, 0, p29)
            end, 0, 1):Play():Wait()
            connection:Disconnect()
            clone:Destroy()
            v32:Destroy()
        end)
    end)
end

function self.getTornadoData(p30, p31) -- line: 585
    for v56, v57 in p30.tornadoes do
        local _ = v56 - 1

        if v57.uuid == p31 == true then
            return v57
        end
    end

    return nil
end

function self.setTornadoRadius(_, p33, p34) -- line: 601
    p33.Pivot.Cylinder.Size = Vector3.new(p34, p33.Pivot.Cylinder.Size.Y, p34)
    p33.Pivot.Inside.Size = Vector3.new(p34, p33.Pivot.Inside.Size.Y, p34)
    p33.Pivot.Outside.Size = Vector3.new(p34, p33.Pivot.Outside.Size.Y, p34)
end

function self.createVectorForce(p35) -- line: 606
    -- upvalues: make (copy)
    local v58 = p35:getLocalHumanoid()

    if v58 ~= nil then
        v58 = v58.RootPart
    end

    if not v58 then
        return nil
    end

    if p35.vectorForce ~= nil then
        local vectorForce = p35.vectorForce

        if vectorForce ~= nil then
            vectorForce:Destroy()
        end
    end

    if p35.vectorForceAttachment ~= nil then
        local vectorForceAttachment = p35.vectorForceAttachment

        if vectorForceAttachment ~= nil then
            vectorForceAttachment:Destroy()
        end
    end

    p35.vectorForceAttachment = make("Attachment", {
        Name = "TornadoVectorForceAttachment",
        Parent = v58
    })
    p35.vectorForce = make("VectorForce", {
        Name = "TornadoVectorForce",
        ApplyAtCenterOfMass = true,
        Force = Vector3.new(0, 0, 0),
        Enabled = true,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        Attachment0 = p35.vectorForceAttachment,
        Parent = v58
    })
end

function self.getKitSkin(_, p37) -- line: 642
    -- upvalues: KnitClient (copy)
    return KnitClient.Controllers.KitController:getKitSkin(p37)
end

KnitClient.CreateController(self.new())

return nil
