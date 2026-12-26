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

    local v8 = table.create(#TrapperTraps)

    for v9, v10 in TrapperTraps do
        local _ = v9 - 1

        v8[v9] = TrapperTrapMeta[v10].setupAnimation
    end

    local v11 = #v8

    table.move(v8, 1, v11, v5 + 1, t5)
    t5[v5 + v11 + 1] = AnimationType.SNAP_TRAP_CLOSE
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
        for _, v12 in p2.trapVisuals do
            v12.update()
        end
    end)
    default.Client:OnEvent("SnapTrapSnared", function(p5) -- line: 95
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), TrapperTrapMeta (copy), getTrapSkinConfig (copy), ItemType (copy), GameSound (copy)
        local snapTrap, entityInstance, kitSkin = p5.snapTrap, p5.entityInstance, p5.kitSkin

        if not snapTrap.Parent then
            return nil
        end

        local v13 = p2.trapVisuals[snapTrap]

        if v13 then
            v13.closed = true
            v13.update()
        end

        local v14 = getTrapSkinConfig(ItemType.SNAP_TRAP, kitSkin)
        local TrapperSurfaceNormal = snapTrap:GetAttribute("TrapperSurfaceNormal")
        local v15 = if v14 == nil then v14 else v14.burstEffect

        if v15 == nil then
            v15 = TrapperTrapMeta[ItemType.SNAP_TRAP].burstEffect
        end

        local snapTrapPosition = snapTrap.Position

        if typeof(TrapperSurfaceNormal) ~= "Vector3" then
            TrapperSurfaceNormal = Vector3.new(0, 1, 0)
        end

        p2:showTrapParticles(v15, snapTrapPosition, TrapperSurfaceNormal)

        local v16 = entityInstance == Players.LocalPlayer.Character or snapTrap:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId

        if v14 ~= nil then
            v14 = v14.triggerSound
        end

        if v14 == nil then
            v14 = GameSound.SNAP_TRAP_CLOSE
        end

        AudioManager:playAudio(v14, {
            position = if v16 then nil else snapTrap.Position
        })
    end)
    default.Client:OnEvent("TrapperTrapThrown", function(p6) -- line: 133
        -- upvalues: p2 (copy), isTrapperTrap (copy)
        local trapType, kitSkin, origin, target = p6.trapType, p6.kitSkin, p6.origin, p6.target
        local duration, normal, startedAt, player = p6.duration, p6.normal, p6.startedAt, p6.player

        if not isTrapperTrap(trapType) then
            return
        end

        local v17 = p2:showThrow(trapType, origin, target, duration, normal, startedAt, player.UserId, kitSkin)

        if if v17 == nil then v17 else v17.placedTrap then
            local v18 = p2.trapVisuals[v17.placedTrap]

            if v18 ~= nil then
                v18.update()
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

        local v19 = getTrapSkinConfig(trapType, kitSkin)
        local v20 = if v19 == nil then v19 else v19.burstEffect

        if v20 == nil then
            v20 = TrapperTrapMeta[trapType].burstEffect
        end

        local BurstColor = v20:GetAttribute("BurstColor")

        if typeof(BurstColor) ~= "Color3" then
            BurstColor = TrapperTrapMeta[trapType].color
        end

        p2:showEffect(position, radius, duration, BurstColor, warning, normal)

        if not warning then
            p2:showTrapParticles(v20, position, normal)
        end

        local INVISIBLE_LANDMINE_EXPLOSION = GameSound.INVISIBLE_LANDMINE_EXPLOSION

        if warning then
            INVISIBLE_LANDMINE_EXPLOSION = GameSound.INVISIBLE_LANDMINE_LONG_BEEP
        elseif trapType == ItemType.VENOM_TRAP then
            INVISIBLE_LANDMINE_EXPLOSION = GameSound.VENOM_TRAP_EXPLODE
        end

        local v21 = not warning and (if v19 == nil then v19 else v19.triggerSound)

        if v21 ~= "" and v21 then
            INVISIBLE_LANDMINE_EXPLOSION = v19.triggerSound
        end

        AudioManager:playAudio(INVISIBLE_LANDMINE_EXPLOSION, {
            position = position
        })
    end)
end

function self.watchTrap(p8, p9, p10) -- line: 206
    -- upvalues: AudioManager (copy), Maid (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), SnapTrapState (copy), TrapperBalance (copy), TrapperTrapMeta (copy), getTrapSkinConfig (copy), isTrapperTrap (copy), trapSettleDuration (copy), trapThrowDuration (copy), ItemType (copy), GameSound (copy)
    local v22 = Maid.new()
    local track, track2
    local v23 = false
    local v24 = false
    local v25 = false
    local v26

    v22:GiveTask(function() -- line: 214
        -- upvalues: v26 (ref)
        local v27 = v26

        if v27 ~= nil then
            v27 = v27:Disconnect()
        end

        return v27
    end)

    local t7, v28

    v28 = function() -- line: 222
        -- upvalues: v28 (ref), p8 (copy), p9 (copy), v23 (ref), v26 (ref), t7 (ref), RunService (copy)
        if p8:updateVisibility(p9, v23, t7.closed) then
            v26 = v26 or RunService.RenderStepped:Connect(v28)
        else
            local v29 = v26

            if v29 ~= nil then
                v29:Disconnect()
            end

            v26 = nil
        end
    end

    local function v30() -- line: 234
        -- upvalues: p9 (copy), p10 (copy), v22 (copy), track (ref), track2 (ref), v23 (ref), v24 (ref), t7 (ref), AudioManager (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), SnapTrapState (copy), TrapperTrapMeta (copy), getTrapSkinConfig (copy), ItemType (copy), GameSound (copy)
        if not v23 then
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

            v22:GiveTask(track5)
            v22:GiveTask(track5:GetMarkerReachedSignal("end"):Connect(function() -- line: 265
                -- upvalues: track5 (copy)
                return track5:AdjustSpeed(0)
            end))
            track5:Play(0, 1, 1.5)

            local track6 = track
            local setupTime, v31, v32

            if track6 then
                local track3 = track2

                if not track3 then
                    local track2 = track

                    if track2.Length > 0 then
                        setupTime = TrapperTrapMeta[p10].setupTime

                        local track2 = track

                        v31 = track2.Length / setupTime

                        local TrapperArmAt = p9:GetAttribute("TrapperArmAt")

                        v32 = if type(TrapperArmAt) == "number" then math.clamp(Workspace:GetServerTimeNow() - (TrapperArmAt - setupTime), 0, setupTime) else 0

                        local track3 = track
                        local track4 = track

                        track3.TimePosition = math.min(track4.Length - 0.001, v32 * v31)

                        local track5 = track

                        track5:AdjustSpeed(if v32 < setupTime then v31 else 0)

                        local v36 = v24

                        if not v36 and v32 < setupTime and p9:GetAttribute("SnapTrapState") == SnapTrapState.SETTING_UP then
                            v24 = true

                            local SNAP_TRAP_SETUP = if p10 == ItemType.SNAP_TRAP then GameSound.SNAP_TRAP_SETUP elseif p10 == ItemType.VENOM_TRAP then GameSound.VENOM_TRAP_SETUP else GameSound.EXPLOSIVE_TRAP_SETUP
                            local v37 = getTrapSkinConfig(p10, (p9:GetAttribute("TrapperKitSkin")))

                            if v37 ~= nil then
                                v37 = v37.setupSound
                            end

                            if v37 ~= nil then
                                SNAP_TRAP_SETUP = v37
                            end

                            local v38 = AudioManager:playAudio(SNAP_TRAP_SETUP, {
                                position = p9.Position,
                                playbackSpeedMultiplier = v31
                            })

                            v38:setProperty("TimePosition", v32 * v31)
                            v22:GiveTask(v38)
                        end
                    end
                end
            end
        else
            if not track then
                local track2 = Model:LoadAnimation(GameAnimationUtil:getAnimation(TrapperTrapMeta[p10].setupAnimation))

                track2.Priority = Enum.AnimationPriority.Idle
                track = track2
                v22:GiveTask(track2)
                v22:GiveTask(track2:GetMarkerReachedSignal("end"):Connect(function() -- line: 274
                    -- upvalues: track2 (copy)
                    return track2:AdjustSpeed(0)
                end))
                v22:GiveTask(track2:GetPropertyChangedSignal("Length"):Connect(function() -- line: 277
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
                        local v39 = track2.Length / setupTime
                        local TrapperArmAt = p9:GetAttribute("TrapperArmAt")
                        local v40 = if type(TrapperArmAt) == "number" then math.clamp(Workspace:GetServerTimeNow() - (TrapperArmAt - setupTime), 0, setupTime) else 0
                        local track3 = track
                        local track4 = track

                        track3.TimePosition = math.min(track4.Length - 0.001, v40 * v39)

                        local track5 = track

                        track5:AdjustSpeed(if v40 < setupTime then v39 else 0)

                        local v44 = v24

                        if not v44 and v40 < setupTime and p9:GetAttribute("SnapTrapState") == SnapTrapState.SETTING_UP then
                            v24 = true

                            local SNAP_TRAP_SETUP = if p10 == ItemType.SNAP_TRAP then GameSound.SNAP_TRAP_SETUP elseif p10 == ItemType.VENOM_TRAP then GameSound.VENOM_TRAP_SETUP else GameSound.EXPLOSIVE_TRAP_SETUP
                            local v45 = getTrapSkinConfig(p10, (p9:GetAttribute("TrapperKitSkin")))

                            if v45 ~= nil then
                                v45 = v45.setupSound
                            end

                            if v45 ~= nil then
                                SNAP_TRAP_SETUP = v45
                            end

                            local v46 = AudioManager:playAudio(SNAP_TRAP_SETUP, {
                                position = p9.Position,
                                playbackSpeedMultiplier = v39
                            })

                            v46:setProperty("TimePosition", v40 * v39)
                            v22:GiveTask(v46)
                        end
                    end
                end
            end
        end
    end

    t7 = {
        closed = p9:GetAttribute("SnapTrapState") == SnapTrapState.USED,
        update = function() -- update | line: 313
            -- upvalues: v28 (ref), p8 (copy), p9 (copy), v23 (ref), v25 (ref), v30 (copy), Workspace (copy), isTrapperTrap (copy), trapSettleDuration (copy), trapThrowDuration (copy)
            local TrapperSurfaceNormal, TrapperLandedAt, TrapperThrowOrigin, PlacedByUserId, v47, v48

            if v25 then
                v48 = true
            elseif p9.Parent then
                TrapperSurfaceNormal = p9:GetAttribute("TrapperSurfaceNormal")
                TrapperLandedAt = p9:GetAttribute("TrapperLandedAt")
                TrapperThrowOrigin = p9:GetAttribute("TrapperThrowOrigin")
                PlacedByUserId = p9:GetAttribute("PlacedByUserId")
                v47 = typeof(TrapperSurfaceNormal) == "Vector3" and type(TrapperLandedAt) == "number" and typeof(TrapperThrowOrigin) == "Vector3"
                v48 = false
            else
                v48 = true
            end

            if v48 then
                return nil
            end

            local Model = p9:FindFirstChild("Model")
            local v49

            for v50 in p8.thrownTraps do
                if p8:matchesThrow(p9, v50) then
                    v49 = v50
                    break
                end
            end

            local v51 = v47

            if v47 then
                v51 = not v49

                if v51 then
                    v51 = type(PlacedByUserId) == "number" and isTrapperTrap(p9.Name)
                end
            end

            if v51 and (TrapperThrowOrigin - p9.Position).Magnitude > 0.01 and Workspace:GetServerTimeNow() + 0.001 < TrapperLandedAt + trapSettleDuration(TrapperSurfaceNormal) then
                local v52 = trapThrowDuration(TrapperThrowOrigin, p9.Position)
                local TrapperKitSkin = p9:GetAttribute("TrapperKitSkin")

                v49 = p8:showThrow(p9.Name, TrapperThrowOrigin, p9.Position, v52, TrapperSurfaceNormal, TrapperLandedAt - v52, PlacedByUserId, TrapperKitSkin)
            end

            if v49 then
                v49.placedTrap = p9
            end

            v23 = v47 and (if Model == nil then Model else Model:IsA("Model")) == true and not v49
            v28()
            v30()
        end
    }
    p8.trapVisuals[p9] = t7

    for _, v53 in { "TrapperKitSkin", "TrapperTeamId", "SnapTrapState", "PlacedByUserId", "TrapperSurfaceNormal", "TrapperLandedAt", "TrapperArmAt", "TrapperThrowOrigin" } do
        v22:GiveTask(p9:GetAttributeChangedSignal(v53):Connect(t7.update))
    end

    v22:GiveTask(p9.DescendantAdded:Connect(function() -- line: 368
        -- upvalues: t7 (ref)
        t7.transparency = nil
        t7.update()
    end))
    v22:GiveTask(p9.Destroying:Once(function() -- line: 372
        -- upvalues: p8 (copy), p9 (copy), v22 (copy), v25 (ref), Workspace (copy), TrapperBalance (copy)
        v25 = true

        local PlacedByUserId = p9:GetAttribute("PlacedByUserId")
        local TrapperLandedAt = p9:GetAttribute("TrapperLandedAt")

        if type(PlacedByUserId) == "number" and type(TrapperLandedAt) == "number" then
            local v54 = TrapperLandedAt + TrapperBalance.SettleTime - Workspace:GetServerTimeNow()

            if v54 > 0 then
                local t11 = {
                    ownerId = PlacedByUserId,
                    landedAt = TrapperLandedAt
                }

                p8.cancelledThrows[t11] = true
                task.delay(v54, function() -- line: 384
                    -- upvalues: t11 (copy), p8 (copy)
                    local v55 = p8.cancelledThrows[t11] ~= nil

                    p8.cancelledThrows[t11] = nil

                    return v55
                end)
            end
        end

        for v56 in p8.thrownTraps do
            if p8:matchesThrow(p9, v56) then
                v56.finish()
            end
        end

        p8.trapVisuals[p9] = nil
        v22:DoCleaning()
    end))
    t7.update()
end

function self.updateVisibility(p11, p12, p13, p14) -- line: 405
    -- upvalues: Players (copy), Workspace (copy), BLOCK_SIZE (copy), SnapTrapState (copy), TrapperBalance (copy), TrapperTrapMeta (copy), isTrapperTrap (copy), GamePlayerUtil (copy)
    local PlacedByUserId = p12:GetAttribute("PlacedByUserId")
    local v57 = if type(PlacedByUserId) == "number" then Players:GetPlayerByUserId(PlacedByUserId) else nil
    local TrapperTeamId = p12:GetAttribute("TrapperTeamId")
    local v58 = if TrapperTeamId == nil then v57 and GamePlayerUtil.getGamePlayer(v57):getTeamId() else TrapperTeamId
    local v59 = PlacedByUserId == Players.LocalPlayer.UserId or v58 ~= nil and v58 == GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()
    local SnapTrapState2 = p12:GetAttribute("SnapTrapState")
    local TrapperArmAt = p12:GetAttribute("TrapperArmAt")
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v60 = if p14 or SnapTrapState2 ~= SnapTrapState.ACTIVE then 0 else 1
    local v61 = false

    if not p13 or p14 then
    elseif SnapTrapState2 == SnapTrapState.SETTING_UP and type(TrapperArmAt) == "number" and isTrapperTrap(p12.Name) then
        v60 = math.clamp(1 - (TrapperArmAt - ServerTimeNow) / TrapperTrapMeta[p12.Name].setupTime, 0, 1)
        v61 = ServerTimeNow < TrapperArmAt
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    local v63 = Character ~= nil and (Character - p12.Position).Magnitude <= BLOCK_SIZE
    local v64 = if v59 then TrapperBalance.FriendlyTransparency elseif v63 then TrapperBalance.NearbyEnemyTransparency else 1
    local v65 = if not p13 then 1 elseif TrapperBalance.ConcealTraps then v60 * v64 else 0
    local v66 = p11.trapVisuals[p12]

    if v66 and v66.transparency ~= v65 then
        v66.transparency = v65

        for _, descendant in p12:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = v65
            end
        end
    end

    return TrapperBalance.ConcealTraps and (v61 or p13 and not v59 and not p14 and SnapTrapState2 == SnapTrapState.ACTIVE)
end

function self.matchesThrow(_, p16, p17) -- line: 452
    local TrapperLandedAt = p16:GetAttribute("TrapperLandedAt")
    local v67 = p16:GetAttribute("PlacedByUserId") == p17.ownerId and p16.Name == p17.trapType

    if not v67 then
        return v67
    end

    local v68 = (p16.Position - p17.target).Magnitude < 0.1

    if not v68 then
        return v68
    end

    if type(TrapperLandedAt) ~= "number" then
        return false
    end

    return math.abs(TrapperLandedAt - p17.landedAt) < 0.001
end

function self.showThrow(p18, p19, p20, p21, p22, p23, p24, p25, p26) -- line: 465
    -- upvalues: make (copy), CollectionService (copy), RunService (copy), Workspace (copy), TrapperBalance (copy), TrapperTrapMeta (copy), getTrapSkinConfig (copy), trapSettleDuration (copy), trapSettlePosition (copy), trapSurfaceCFrame (copy), trapThrowPosition (copy)
    local v70 = p24 + p22

    for v71 in p18.cancelledThrows do
        if v71.ownerId == p25 and math.abs(v71.landedAt - v70) < 0.001 then
            return nil
        end
    end

    for v73 in p18.thrownTraps do
        local v74 = v73.ownerId == p25 and v73.trapType == p19

        if v74 then
            v74 = (v73.target - p21).Magnitude < 0.1
            v74 = v74 and math.abs(v73.landedAt - v70) < 0.001
        end

        if v74 then
            return v73
        end
    end

    local v76 = trapSettleDuration(p23)
    local v77 = v70 + v76
    local v78 = v70 + math.max(v76, TrapperBalance.SettleTime)

    if v78 <= Workspace:GetServerTimeNow() then
        return nil
    end

    local v79 = getTrapSkinConfig(p19, p26)

    if v79 ~= nil then
        v79 = v79.model
    end

    if v79 == nil then
        v79 = TrapperTrapMeta[p19].model
    end

    local clone = v79.Root:Clone()
    local t12 = {
        clone
    }
    local v80 = #t12
    local Descendants = clone:GetDescendants()

    table.move(Descendants, 1, #Descendants, v80 + 1, t12)

    for _, v81 in t12 do
        for _, v82 in CollectionService:GetTags(v81) do
            CollectionService:RemoveTag(v81, v82)
        end

        if v81:IsA("BasePart") then
            v81.Anchored = true
            v81.CanCollide = false
            v81.CanTouch = false
            v81.CanQuery = false
        end
    end

    local v83 = make("Model", {
        Name = "TrapperThrow"
    })

    clone.Parent = v83
    v83.PrimaryPart = clone
    v83:SetPrimaryPartCFrame(trapSurfaceCFrame(p20, p23))
    v83.Parent = Workspace

    local connection
    local v84 = false
    local t13

    t13 = {
        ownerId = p25,
        trapType = p19,
        target = p21,
        landedAt = v70,
        finish = function() -- finish | line: 533
            -- upvalues: p18 (copy), v83 (copy), connection (ref), v84 (ref), t13 (ref)
            if v84 then
                return nil
            end

            v84 = true

            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            p18.thrownTraps[t13] = nil
            v83:Destroy()

            if t13.placedTrap then
                local v85 = p18.trapVisuals[t13.placedTrap]

                if v85 ~= nil then
                    v85.update()
                end
            end
        end
    }

    for v86 in p18.trapVisuals do
        if p18:matchesThrow(v86, t13) then
            t13.placedTrap = v86
            break
        end
    end

    p18.thrownTraps[t13] = true

    local function v87() -- line: 561
        -- upvalues: p20 (copy), p21 (copy), p22 (copy), p23 (copy), p24 (copy), v70 (copy), v76 (copy), v77 (copy), v78 (copy), v83 (copy), t13 (ref), Workspace (copy), trapSettlePosition (copy), trapSurfaceCFrame (copy), trapThrowPosition (copy)
        if not v83.Parent then
            t13.finish()

            return nil
        end

        local ServerTimeNow = Workspace:GetServerTimeNow()

        if v78 <= ServerTimeNow or t13.placedTrap and v77 <= ServerTimeNow then
            v83:SetPrimaryPartCFrame(trapSurfaceCFrame(p21, p23))
            t13.finish()
        elseif v70 <= ServerTimeNow then
            v83:SetPrimaryPartCFrame(trapSurfaceCFrame(trapSettlePosition(p20, p21, p23, if v76 > 0 then math.clamp((ServerTimeNow - v70) / v76, 0, 1) else 1), p23))
        else
            local v92 = math.clamp((ServerTimeNow - p24) / math.max(p22, 0.01), 0, 1)

            v83:SetPrimaryPartCFrame(trapSurfaceCFrame(trapThrowPosition(p20, p21, v92, p23), p23) * CFrame.Angles(0, v92 * 3.141592653589793 * 2, 0))
        end
    end

    connection = RunService.RenderStepped:Connect(v87)
    v87()

    return if not v84 then t13 else nil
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
    local v93 = make("Folder", {
        Name = p36 and "TrapperExplosionWarning" or "TrapperBurst",
        Parent = Workspace
    })
    local v95 = trapSurfaceCFrame(p32 - p37 * 1.43, p37)
    local t16 = {
        Name = "Area",
        Shape = Enum.PartType.Cylinder,
        Size = Vector3.new(0.06, p33 * 2, p33 * 2),
        CFrame = v95 * CFrame.Angles(0, 0, 1.5707963267948966)
    }

    t16.Anchored = true
    t16.CanCollide = false
    t16.CanTouch = false
    t16.CanQuery = false
    t16.CastShadow = false
    t16.Material = Enum.Material.Neon
    t16.Color = p35
    t16.Transparency = p36 and 0.75 or 0.5
    t16.Parent = v93

    local v98 = make("Part", t16)
    local t17 = {}
    local n1 = 0
    local v99 = false

    while true do
        if v99 then
            n1 += 1
        else
            v99 = true
        end

        if n1 < 32 then
            local v100 = n1 / 32 * 3.141592653589793 * 2
            local v101 = (n1 + 1) / 32 * 3.141592653589793 * 2
            local v104 = v95:PointToWorldSpace((Vector3.new(math.cos(v100) * p33, 0, math.sin(v100) * p33)))
            local v107 = v95:PointToWorldSpace((Vector3.new(math.cos(v101) * p33, 0, math.sin(v101) * p33)))
            local clone = v98:Clone()

            clone.Name = "Boundary"
            clone.Shape = Enum.PartType.Block
            clone.Size = Vector3.new(0.12, 0.1, (v107 - v104).Magnitude)
            clone.CFrame = CFrame.lookAt(v104:Lerp(v107, 0.5), v107, p37)
            clone.Transparency = 0.1
            clone.Parent = v93
            table.insert(t17, clone)
            continue
        end

        break
    end

    local clone = if p36 then nil else v98:Clone()

    if clone then
        clone.Name = "Burst"
        clone.Shape = Enum.PartType.Ball
        clone.Size = Vector3.new(1, 1, 1)
        clone.Position = p32
        clone.Transparency = 0.55
        clone.Parent = v93
    end

    local elapsed = os.clock()
    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 658
        -- upvalues: p33 (copy), p34 (copy), p36 (copy), v93 (copy), v98 (copy), t17 (copy), clone (copy), elapsed (copy), connection (ref)
        if not v93.Parent then
            connection:Disconnect()
            v93:Destroy()

            return nil
        end

        local v109 = math.clamp((os.clock() - elapsed) / math.max(p34, 0.1), 0, 1)

        v98.Transparency = if p36 then math.sin(v109 * 3.141592653589793 * 8) * 0.12 + 0.7 else v109 * 0.5 + 0.5

        for _, v112 in t17 do
            if p36 then
                v112.Transparency = 0.1
            else
                v112.Transparency = v109
            end
        end

        if clone then
            clone.Size = Vector3.new(1, 1, 1) * math.max(0.1, p33 * 2 * (1 - (1 - v109) ^ 3))
            clone.Transparency = v109 * 0.45 + 0.55
        end

        if v109 >= 1 then
            connection:Disconnect()
            v93:Destroy()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
