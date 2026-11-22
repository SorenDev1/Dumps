-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, Workspace = services.CollectionService, services.Players, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local SnapTrapState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "snap-trap-state").SnapTrapState
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-constants")
local TrapperBalance, TrapperTrapMeta, TrapperTraps = v1.TrapperBalance, v1.TrapperTrapMeta, v1.TrapperTraps
local getTrapSkinConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-skin-util").getTrapSkinConfig
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-util")
local isTrapperTrap, trapSettleDuration, trapSettlePosition, trapSurfaceCFrame = v2.isTrapperTrap, v2.trapSettleDuration, v2.trapSettlePosition, v2.trapSurfaceCFrame
local trapThrowDuration, trapThrowPosition = v2.trapThrowDuration, v2.trapThrowPosition
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "TrapperVisualController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 46
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 50
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "TrapperVisualController"
    p1.trapVisuals = {}
    p1.thrownTraps = {}
    p1.cancelledThrows = {}
end

function self.KnitStart(p2) -- line: 57
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), Players (copy), KnitController (copy), AnimationType (copy), TrapperTrapMeta (copy), TrapperTraps (copy), getTrapSkinConfig (copy), isTrapperTrap (copy), ItemType (copy), GamePlayerUtil (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)

    local PreloadController = KnitClient.Controllers.PreloadController
    local t4 = {}
    local t5 = {}
    local v5 = #t5

    local function v6(p3) -- line: 64
        -- upvalues: TrapperTrapMeta (copy)
        return TrapperTrapMeta[p3].setupAnimation
    end

    local v7 = table.create(#TrapperTraps)

    for v8, v9 in TrapperTraps do
        local _ = v8 - 1

        v7[v8] = TrapperTrapMeta[v9].setupAnimation
    end

    local v10 = #v7

    table.move(v7, 1, v10, v5 + 1, t5)
    t5[v5 + v10 + 1] = AnimationType.SNAP_TRAP_CLOSE
    t4.animations = t5
    PreloadController:runPreload(t4)
    WatchCollectionTag("trapper_trap", function(p4) -- line: 79
        -- upvalues: p2 (copy), isTrapperTrap (copy)
        if p4:IsA("BasePart") and isTrapperTrap(p4.Name) and p2.trapVisuals[p4] == nil then
            p2:watchTrap(p4, p4.Name)
        end
    end)
    GamePlayerUtil.getGamePlayer(Players.LocalPlayer):watchTeamId(function() -- line: 90
        -- upvalues: p2 (copy)
        for _, v11 in p2.trapVisuals do
            v11.update()
        end
    end)
    default.Client:OnEvent("SnapTrapSnared", function(p5) -- line: 95
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), TrapperTrapMeta (copy), getTrapSkinConfig (copy), ItemType (copy), GameSound (copy)
        local snapTrap, entityInstance, kitSkin = p5.snapTrap, p5.entityInstance, p5.kitSkin

        if not snapTrap.Parent then
            return nil
        end

        local v12 = p2.trapVisuals[snapTrap]

        if v12 then
            v12.closed = true
            v12.update()
        end

        local v13 = getTrapSkinConfig(ItemType.SNAP_TRAP, kitSkin)
        local TrapperSurfaceNormal = snapTrap:GetAttribute("TrapperSurfaceNormal")
        local v14 = if v13 == nil then v13 else v13.burstEffect

        if v14 == nil then
            v14 = TrapperTrapMeta[ItemType.SNAP_TRAP].burstEffect
        end

        local snapTrapPosition = snapTrap.Position

        if typeof(TrapperSurfaceNormal) ~= "Vector3" then
            TrapperSurfaceNormal = Vector3.new(0, 1, 0)
        end

        p2:showTrapParticles(v14, snapTrapPosition, TrapperSurfaceNormal)

        local v15 = entityInstance == Players.LocalPlayer.Character or snapTrap:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId

        if v13 ~= nil then
            v13 = v13.triggerSound
        end

        if v13 == nil then
            v13 = GameSound.SNAP_TRAP_CLOSE
        end

        AudioManager:playAudio(v13, {
            position = if v15 then nil else snapTrap.Position
        })
    end)
    default.Client:OnEvent("TrapperTrapThrown", function(p6) -- line: 133
        -- upvalues: p2 (copy), isTrapperTrap (copy)
        local trapType, kitSkin, origin, target = p6.trapType, p6.kitSkin, p6.origin, p6.target
        local duration, normal, startedAt, player = p6.duration, p6.normal, p6.startedAt, p6.player

        if not isTrapperTrap(trapType) then
            return
        end

        local v16 = p2:showThrow(trapType, origin, target, duration, normal, startedAt, player.UserId, kitSkin)

        if if v16 == nil then v16 else v16.placedTrap then
            local v17 = p2.trapVisuals[v16.placedTrap]

            if v17 ~= nil then
                v17.update()
            end
        end
    end)
    default.Client:OnEvent("TrapperTrapEffect", function(p7) -- line: 158
        -- upvalues: p2 (copy), AudioManager (copy), TrapperTrapMeta (copy), getTrapSkinConfig (copy), isTrapperTrap (copy), ItemType (copy), GameSound (copy)
        local trapType, kitSkin, position, radius = p7.trapType, p7.kitSkin, p7.position, p7.radius
        local duration, warning, normal = p7.duration, p7.warning, p7.normal

        if not isTrapperTrap(trapType) then
            return nil
        end

        local v18 = getTrapSkinConfig(trapType, kitSkin)
        local v19 = if v18 == nil then v18 else v18.burstEffect

        if v19 == nil then
            v19 = TrapperTrapMeta[trapType].burstEffect
        end

        local BurstColor = v19:GetAttribute("BurstColor")

        if typeof(BurstColor) ~= "Color3" then
            BurstColor = TrapperTrapMeta[trapType].color
        end

        p2:showEffect(position, radius, duration, BurstColor, warning, normal)

        if not warning then
            p2:showTrapParticles(v19, position, normal)
        end

        local INVISIBLE_LANDMINE_EXPLOSION = GameSound.INVISIBLE_LANDMINE_EXPLOSION

        if warning then
            INVISIBLE_LANDMINE_EXPLOSION = GameSound.INVISIBLE_LANDMINE_LONG_BEEP
        elseif trapType == ItemType.VENOM_TRAP then
            INVISIBLE_LANDMINE_EXPLOSION = GameSound.VENOM_TRAP_EXPLODE
        end

        local v20 = not warning and (if v18 == nil then v18 else v18.triggerSound)

        if v20 ~= "" and v20 then
            INVISIBLE_LANDMINE_EXPLOSION = v18.triggerSound
        end

        AudioManager:playAudio(INVISIBLE_LANDMINE_EXPLOSION, {
            position = position
        })
    end)
end

function self.watchTrap(p8, p9, p10) -- line: 206
    -- upvalues: AudioManager (copy), Maid (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), SnapTrapState (copy), TrapperBalance (copy), TrapperTrapMeta (copy), getTrapSkinConfig (copy), isTrapperTrap (copy), trapSettleDuration (copy), trapThrowDuration (copy), ItemType (copy), GameSound (copy)
    local v21 = Maid.new()
    local track, track2
    local v22 = false
    local v23 = false
    local v24 = false
    local v25

    v21:GiveTask(function() -- line: 214
        -- upvalues: v25 (ref)
        local v26 = v25

        if v26 ~= nil then
            v26 = v26:Disconnect()
        end

        return v26
    end)

    local t7, v27

    v27 = function() -- line: 222
        -- upvalues: v27 (ref), p8 (copy), p9 (copy), v22 (ref), v25 (ref), t7 (ref), RunService (copy)
        if p8:updateVisibility(p9, v22, t7.closed) then
            v25 = v25 or RunService.RenderStepped:Connect(v27)
        else
            local v28 = v25

            if v28 ~= nil then
                v28:Disconnect()
            end

            v25 = nil
        end
    end

    local function v29() -- line: 234
        -- upvalues: p9 (copy), p10 (copy), v21 (copy), track (ref), track2 (ref), v22 (ref), v23 (ref), t7 (ref), AudioManager (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), SnapTrapState (copy), TrapperTrapMeta (copy), getTrapSkinConfig (copy), ItemType (copy), GameSound (copy)
        if not v22 then
            return nil
        end

        local Model = p9:FindFirstChild("Model")

        if Model ~= nil then
            Model = Model:FindFirstChild("AnimationController")

            if Model ~= nil then
                Model = Model:FindFirstChild("Animator")
            end
        end

        if not (if Model == nil then Model else Model:IsA("Animator")) then
            return nil
        end

        if p10 == ItemType.SNAP_TRAP and (t7.closed or p9:GetAttribute("SnapTrapState") == SnapTrapState.USED) then
            if track2 then
                return nil
            end

            local track3 = track

            if track3 ~= nil then
                track3:Stop(0)
            end

            track2 = Model:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SNAP_TRAP_CLOSE))

            local track4 = track2

            track4.Priority = Enum.AnimationPriority.Action

            local track5 = track2

            v21:GiveTask(track5)
            v21:GiveTask(track5:GetMarkerReachedSignal("end"):Connect(function() -- line: 265
                -- upvalues: track5 (copy)
                return track5:AdjustSpeed(0)
            end))
            track5:Play(0, 1, 1.5)

            local track6 = track
            local setupTime, v30, v31

            if track6 then
                local track3 = track2

                if not track3 then
                    local track2 = track

                    if track2.Length > 0 then
                        setupTime = TrapperTrapMeta[p10].setupTime

                        local track2 = track

                        v30 = track2.Length / setupTime

                        local TrapperArmAt = p9:GetAttribute("TrapperArmAt")

                        v31 = if type(TrapperArmAt) == "number" then math.clamp(Workspace:GetServerTimeNow() - (TrapperArmAt - setupTime), 0, setupTime) else 0

                        local track3 = track
                        local track4 = track

                        track3.TimePosition = math.min(track4.Length - 0.001, v31 * v30)

                        local track5 = track

                        track5:AdjustSpeed(if v31 < setupTime then v30 else 0)

                        local v35 = v23

                        if not v35 and v31 < setupTime and p9:GetAttribute("SnapTrapState") == SnapTrapState.SETTING_UP then
                            v23 = true

                            local SNAP_TRAP_SETUP = if p10 == ItemType.SNAP_TRAP then GameSound.SNAP_TRAP_SETUP elseif p10 == ItemType.VENOM_TRAP then GameSound.VENOM_TRAP_SETUP else GameSound.EXPLOSIVE_TRAP_SETUP
                            local v36 = getTrapSkinConfig(p10, (p9:GetAttribute("TrapperKitSkin")))

                            if v36 ~= nil then
                                v36 = v36.setupSound
                            end

                            if v36 ~= nil then
                                SNAP_TRAP_SETUP = v36
                            end

                            local v37 = AudioManager:playAudio(SNAP_TRAP_SETUP, {
                                position = p9.Position,
                                playbackSpeedMultiplier = v30
                            })

                            v37:setProperty("TimePosition", v31 * v30)
                            v21:GiveTask(v37)
                        end
                    end
                end
            end
        else
            if not track then
                local track2 = Model:LoadAnimation(GameAnimationUtil:getAnimation(TrapperTrapMeta[p10].setupAnimation))

                track2.Priority = Enum.AnimationPriority.Idle
                track = track2
                v21:GiveTask(track2)
                v21:GiveTask(track2:GetMarkerReachedSignal("end"):Connect(function() -- line: 274
                    -- upvalues: track2 (copy)
                    return track2:AdjustSpeed(0)
                end))
                v21:GiveTask(track2:GetPropertyChangedSignal("Length"):Connect(function() -- line: 277
                    -- upvalues: t7 (ref)
                    return t7.update()
                end))
                track2:Play(0)
            end

            local track3 = track

            if track3 then
                local track3 = track2

                if not track3 then
                    local track2 = track

                    if track2.Length > 0 then
                        local setupTime = TrapperTrapMeta[p10].setupTime
                        local track2 = track
                        local v38 = track2.Length / setupTime
                        local TrapperArmAt = p9:GetAttribute("TrapperArmAt")
                        local v39 = if type(TrapperArmAt) == "number" then math.clamp(Workspace:GetServerTimeNow() - (TrapperArmAt - setupTime), 0, setupTime) else 0
                        local track3 = track
                        local track4 = track

                        track3.TimePosition = math.min(track4.Length - 0.001, v39 * v38)

                        local track5 = track

                        track5:AdjustSpeed(if v39 < setupTime then v38 else 0)

                        local v43 = v23

                        if not v43 and v39 < setupTime and p9:GetAttribute("SnapTrapState") == SnapTrapState.SETTING_UP then
                            v23 = true

                            local SNAP_TRAP_SETUP = if p10 == ItemType.SNAP_TRAP then GameSound.SNAP_TRAP_SETUP elseif p10 == ItemType.VENOM_TRAP then GameSound.VENOM_TRAP_SETUP else GameSound.EXPLOSIVE_TRAP_SETUP
                            local v44 = getTrapSkinConfig(p10, (p9:GetAttribute("TrapperKitSkin")))

                            if v44 ~= nil then
                                v44 = v44.setupSound
                            end

                            if v44 ~= nil then
                                SNAP_TRAP_SETUP = v44
                            end

                            local v45 = AudioManager:playAudio(SNAP_TRAP_SETUP, {
                                position = p9.Position,
                                playbackSpeedMultiplier = v38
                            })

                            v45:setProperty("TimePosition", v39 * v38)
                            v21:GiveTask(v45)
                        end
                    end
                end
            end
        end
    end

    t7 = {
        closed = p9:GetAttribute("SnapTrapState") == SnapTrapState.USED,
        update = function() -- update | line: 313
            -- upvalues: v27 (ref), p8 (copy), p9 (copy), v22 (ref), v24 (ref), v29 (copy), Workspace (copy), isTrapperTrap (copy), trapSettleDuration (copy), trapThrowDuration (copy)
            local TrapperSurfaceNormal, TrapperLandedAt, TrapperThrowOrigin, PlacedByUserId, v46, v47

            if v24 then
                v47 = true
            elseif p9.Parent then
                TrapperSurfaceNormal = p9:GetAttribute("TrapperSurfaceNormal")
                TrapperLandedAt = p9:GetAttribute("TrapperLandedAt")
                TrapperThrowOrigin = p9:GetAttribute("TrapperThrowOrigin")
                PlacedByUserId = p9:GetAttribute("PlacedByUserId")
                v46 = typeof(TrapperSurfaceNormal) == "Vector3" and type(TrapperLandedAt) == "number" and typeof(TrapperThrowOrigin) == "Vector3"
                v47 = false
            else
                v47 = true
            end

            if v47 then
                return nil
            end

            local Model = p9:FindFirstChild("Model")
            local v48

            for v49 in p8.thrownTraps do
                if p8:matchesThrow(p9, v49) then
                    v48 = v49
                    break
                end
            end

            local v50 = v46

            if v46 then
                v50 = not v48

                if v50 then
                    v50 = type(PlacedByUserId) == "number" and isTrapperTrap(p9.Name)
                end
            end

            if v50 and (TrapperThrowOrigin - p9.Position).Magnitude > 0.01 and Workspace:GetServerTimeNow() + 0.001 < TrapperLandedAt + trapSettleDuration(TrapperSurfaceNormal) then
                local v51 = trapThrowDuration(TrapperThrowOrigin, p9.Position)
                local TrapperKitSkin = p9:GetAttribute("TrapperKitSkin")

                v48 = p8:showThrow(p9.Name, TrapperThrowOrigin, p9.Position, v51, TrapperSurfaceNormal, TrapperLandedAt - v51, PlacedByUserId, TrapperKitSkin)
            end

            if v48 then
                v48.placedTrap = p9
            end

            v22 = v46 and (if Model == nil then Model else Model:IsA("Model")) == true and not v48
            v27()
            v29()
        end
    }
    p8.trapVisuals[p9] = t7

    for _, v52 in { "TrapperKitSkin", "TrapperTeamId", "SnapTrapState", "PlacedByUserId", "TrapperSurfaceNormal", "TrapperLandedAt", "TrapperArmAt", "TrapperThrowOrigin" } do
        v21:GiveTask(p9:GetAttributeChangedSignal(v52):Connect(t7.update))
    end

    v21:GiveTask(p9.DescendantAdded:Connect(function() -- line: 368
        -- upvalues: t7 (ref)
        t7.transparency = nil
        t7.update()
    end))
    v21:GiveTask(p9.Destroying:Once(function() -- line: 372
        -- upvalues: p8 (copy), p9 (copy), v21 (copy), v24 (ref), Workspace (copy), TrapperBalance (copy)
        v24 = true

        local PlacedByUserId = p9:GetAttribute("PlacedByUserId")
        local TrapperLandedAt = p9:GetAttribute("TrapperLandedAt")

        if type(PlacedByUserId) == "number" and type(TrapperLandedAt) == "number" then
            local v53 = TrapperLandedAt + TrapperBalance.SettleTime - Workspace:GetServerTimeNow()

            if v53 > 0 then
                local t11 = {
                    ownerId = PlacedByUserId,
                    landedAt = TrapperLandedAt
                }

                p8.cancelledThrows[t11] = true
                task.delay(v53, function() -- line: 384
                    -- upvalues: t11 (copy), p8 (copy)
                    local v54 = p8.cancelledThrows[t11] ~= nil

                    p8.cancelledThrows[t11] = nil

                    return v54
                end)
            end
        end

        for v55 in p8.thrownTraps do
            if p8:matchesThrow(p9, v55) then
                v55.finish()
            end
        end

        p8.trapVisuals[p9] = nil
        v21:DoCleaning()
    end))
    t7.update()
end

function self.updateVisibility(p11, p12, p13, p14) -- line: 405
    -- upvalues: Players (copy), Workspace (copy), BLOCK_SIZE (copy), SnapTrapState (copy), TrapperBalance (copy), TrapperTrapMeta (copy), isTrapperTrap (copy), GamePlayerUtil (copy)
    local PlacedByUserId = p12:GetAttribute("PlacedByUserId")
    local v56 = if type(PlacedByUserId) == "number" then Players:GetPlayerByUserId(PlacedByUserId) else nil
    local TrapperTeamId = p12:GetAttribute("TrapperTeamId")
    local v57 = if TrapperTeamId == nil then v56 and GamePlayerUtil.getGamePlayer(v56):getTeamId() else TrapperTeamId
    local v58 = PlacedByUserId == Players.LocalPlayer.UserId or v57 ~= nil and v57 == GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()
    local SnapTrapState2 = p12:GetAttribute("SnapTrapState")
    local TrapperArmAt = p12:GetAttribute("TrapperArmAt")
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v59 = if p14 or SnapTrapState2 ~= SnapTrapState.ACTIVE then 0 else 1
    local v60 = false

    if not p13 or p14 then
    elseif SnapTrapState2 == SnapTrapState.SETTING_UP and type(TrapperArmAt) == "number" and isTrapperTrap(p12.Name) then
        v59 = math.clamp(1 - (TrapperArmAt - ServerTimeNow) / TrapperTrapMeta[p12.Name].setupTime, 0, 1)
        v60 = ServerTimeNow < TrapperArmAt
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    local v62 = Character ~= nil and (Character - p12.Position).Magnitude <= BLOCK_SIZE
    local v63 = if v58 then TrapperBalance.FriendlyTransparency elseif v62 then TrapperBalance.NearbyEnemyTransparency else 1
    local v64 = if not p13 then 1 elseif TrapperBalance.ConcealTraps then v59 * v63 else 0
    local v65 = p11.trapVisuals[p12]

    if v65 and v65.transparency ~= v64 then
        v65.transparency = v64

        for _, descendant in p12:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = v64
            end
        end
    end

    return TrapperBalance.ConcealTraps and (v60 or p13 and not v58 and not p14 and SnapTrapState2 == SnapTrapState.ACTIVE)
end

function self.matchesThrow(_, p16, p17) -- line: 452
    local TrapperLandedAt = p16:GetAttribute("TrapperLandedAt")
    local v66 = p16:GetAttribute("PlacedByUserId") == p17.ownerId and p16.Name == p17.trapType

    if not v66 then
        return v66
    end

    local v67 = (p16.Position - p17.target).Magnitude < 0.1

    if not v67 then
        return v67
    end

    if type(TrapperLandedAt) ~= "number" then
        return false
    end

    return math.abs(TrapperLandedAt - p17.landedAt) < 0.001
end

function self.showThrow(p18, p19, p20, p21, p22, p23, p24, p25, p26) -- line: 465
    -- upvalues: make (copy), CollectionService (copy), RunService (copy), Workspace (copy), TrapperBalance (copy), TrapperTrapMeta (copy), getTrapSkinConfig (copy), trapSettleDuration (copy), trapSettlePosition (copy), trapSurfaceCFrame (copy), trapThrowPosition (copy)
    local v69 = p24 + p22

    for v70 in p18.cancelledThrows do
        if v70.ownerId == p25 and math.abs(v70.landedAt - v69) < 0.001 then
            return nil
        end
    end

    for v72 in p18.thrownTraps do
        local v73 = v72.ownerId == p25 and v72.trapType == p19

        if v73 then
            v73 = (v72.target - p21).Magnitude < 0.1
            v73 = v73 and math.abs(v72.landedAt - v69) < 0.001
        end

        if v73 then
            return v72
        end
    end

    local v75 = trapSettleDuration(p23)
    local v76 = v69 + v75
    local v77 = v69 + math.max(v75, TrapperBalance.SettleTime)

    if v77 <= Workspace:GetServerTimeNow() then
        return nil
    end

    local v78 = getTrapSkinConfig(p19, p26)

    if v78 ~= nil then
        v78 = v78.model
    end

    if v78 == nil then
        v78 = TrapperTrapMeta[p19].model
    end

    local clone = v78.Root:Clone()
    local t12 = {
        clone
    }
    local v79 = #t12
    local Descendants = clone:GetDescendants()

    table.move(Descendants, 1, #Descendants, v79 + 1, t12)

    for _, v80 in t12 do
        for _, v81 in CollectionService:GetTags(v80) do
            CollectionService:RemoveTag(v80, v81)
        end

        if v80:IsA("BasePart") then
            v80.Anchored = true
            v80.CanCollide = false
            v80.CanTouch = false
            v80.CanQuery = false
        end
    end

    local v82 = make("Model", {
        Name = "TrapperThrow"
    })

    clone.Parent = v82
    v82.PrimaryPart = clone
    v82:SetPrimaryPartCFrame(trapSurfaceCFrame(p20, p23))
    v82.Parent = Workspace

    local connection
    local v83 = false
    local t13

    t13 = {
        ownerId = p25,
        trapType = p19,
        target = p21,
        landedAt = v69,
        finish = function() -- finish | line: 533
            -- upvalues: p18 (copy), v82 (copy), connection (ref), v83 (ref), t13 (ref)
            if v83 then
                return nil
            end

            v83 = true

            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            p18.thrownTraps[t13] = nil
            v82:Destroy()

            if t13.placedTrap then
                local v84 = p18.trapVisuals[t13.placedTrap]

                if v84 ~= nil then
                    v84.update()
                end
            end
        end
    }

    for v85 in p18.trapVisuals do
        if p18:matchesThrow(v85, t13) then
            t13.placedTrap = v85
            break
        end
    end

    p18.thrownTraps[t13] = true

    local function v86() -- line: 561
        -- upvalues: p20 (copy), p21 (copy), p22 (copy), p23 (copy), p24 (copy), v69 (copy), v75 (copy), v76 (copy), v77 (copy), v82 (copy), t13 (ref), Workspace (copy), trapSettlePosition (copy), trapSurfaceCFrame (copy), trapThrowPosition (copy)
        if not v82.Parent then
            t13.finish()

            return nil
        end

        local ServerTimeNow = Workspace:GetServerTimeNow()

        if v77 <= ServerTimeNow or t13.placedTrap and v76 <= ServerTimeNow then
            v82:SetPrimaryPartCFrame(trapSurfaceCFrame(p21, p23))
            t13.finish()
        elseif v69 <= ServerTimeNow then
            v82:SetPrimaryPartCFrame(trapSurfaceCFrame(trapSettlePosition(p20, p21, p23, if v75 > 0 then math.clamp((ServerTimeNow - v69) / v75, 0, 1) else 1), p23))
        else
            local v91 = math.clamp((ServerTimeNow - p24) / math.max(p22, 0.01), 0, 1)

            v82:SetPrimaryPartCFrame(trapSurfaceCFrame(trapThrowPosition(p20, p21, v91, p23), p23) * CFrame.Angles(0, v91 * 3.141592653589793 * 2, 0))
        end
    end

    connection = RunService.RenderStepped:Connect(v86)
    v86()

    return if not v83 then t13 else nil
end

function self.showTrapParticles(_, p28, p29, p30) -- line: 585
    -- upvalues: Workspace (copy), trapSurfaceCFrame (copy), EffectUtil (copy)
    local clone = p28:Clone()

    clone.CFrame = trapSurfaceCFrame(p29, p30)
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 3
    })
end

function self.showEffect(_, p32, p33, p34, p35, p36, p37) -- line: 593
    -- upvalues: make (copy), RunService (copy), Workspace (copy), trapSurfaceCFrame (copy)
    local v92 = make("Folder", {
        Name = p36 and "TrapperExplosionWarning" or "TrapperBurst",
        Parent = Workspace
    })
    local v94 = trapSurfaceCFrame(p32 - p37 * 1.43, p37)
    local t16 = {
        Name = "Area",
        Shape = Enum.PartType.Cylinder,
        Size = Vector3.new(0.06, p33 * 2, p33 * 2),
        CFrame = v94 * CFrame.Angles(0, 0, 1.5707963267948966)
    }

    t16.Anchored = true
    t16.CanCollide = false
    t16.CanTouch = false
    t16.CanQuery = false
    t16.CastShadow = false
    t16.Material = Enum.Material.Neon
    t16.Color = p35
    t16.Transparency = p36 and 0.75 or 0.5
    t16.Parent = v92

    local v97 = make("Part", t16)
    local t17 = {}
    local n1 = 0
    local v98 = false

    while true do
        if v98 then
            n1 += 1
        else
            v98 = true
        end

        if n1 < 32 then
            local v99 = n1 / 32 * 3.141592653589793 * 2
            local v100 = (n1 + 1) / 32 * 3.141592653589793 * 2
            local v103 = v94:PointToWorldSpace((Vector3.new(math.cos(v99) * p33, 0, math.sin(v99) * p33)))
            local v106 = v94:PointToWorldSpace((Vector3.new(math.cos(v100) * p33, 0, math.sin(v100) * p33)))
            local clone = v97:Clone()

            clone.Name = "Boundary"
            clone.Shape = Enum.PartType.Block
            clone.Size = Vector3.new(0.12, 0.1, (v106 - v103).Magnitude)
            clone.CFrame = CFrame.lookAt(v103:Lerp(v106, 0.5), v106, p37)
            clone.Transparency = 0.1
            clone.Parent = v92
            table.insert(t17, clone)
            continue
        end

        break
    end

    local clone = if p36 then nil else v97:Clone()

    if clone then
        clone.Name = "Burst"
        clone.Shape = Enum.PartType.Ball
        clone.Size = Vector3.new(1, 1, 1)
        clone.Position = p32
        clone.Transparency = 0.55
        clone.Parent = v92
    end

    local elapsed = os.clock()
    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 658
        -- upvalues: p33 (copy), p34 (copy), p36 (copy), v92 (copy), v97 (copy), t17 (copy), clone (copy), elapsed (copy), connection (ref)
        if not v92.Parent then
            connection:Disconnect()
            v92:Destroy()

            return nil
        end

        local v108 = math.clamp((os.clock() - elapsed) / math.max(p34, 0.1), 0, 1)

        v97.Transparency = if p36 then math.sin(v108 * 3.141592653589793 * 8) * 0.12 + 0.7 else v108 * 0.5 + 0.5

        for _, v111 in t17 do
            if p36 then
                v111.Transparency = 0.1
            else
                v111.Transparency = v108
            end
        end

        if clone then
            clone.Size = Vector3.new(1, 1, 1) * math.max(0.1, p33 * 2 * (1 - (1 - v108) ^ 3))
            clone.Transparency = v108 * 0.45 + 0.55
        end

        if v108 >= 1 then
            connection:Disconnect()
            v92:Destroy()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
