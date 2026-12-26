-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local SetUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").SetUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, ExpireList, ExpireMap, AudioManager = out.AnimationUtil, out.ExpireList, out.ExpireMap, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local IgnisUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "ignis", "ignis-util").IgnisUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SpiritBridgeProgressApp = RuntimeLib.import(script, script.Parent, "spirit-bridge-progress-bar").SpiritBridgeProgressApp
local SPIRIT_BRIDGE_DURATION, _ = BalanceFile.SPIRIT_BRIDGE_DURATION, BalanceFile.SPIRIT_BRIDGE_MOVEMENT_SPEED_MULTIPLIER
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "SpiritBridgeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: ExpireList (copy), ExpireMap (copy), KnitController (copy), SPIRIT_BRIDGE_DURATION (copy)
    KnitController.constructor(p1)
    p1.Name = "SpiritBridgeController"
    p1.recentlyTouchedBridge = ExpireList.new(0.1)
    p1.activeBridgeWalkerMap = ExpireMap.new(SPIRIT_BRIDGE_DURATION)
    p1.recentHealAttempts = ExpireList.new(0.1)
    p1.bridgeSegmentInfo = {}
end

function self.KnitStart(p2) -- line: 57
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), KnitController (copy), EntityUtil (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("RequestSpiritBridgeDownload"):SendToServer()
    default.Client:OnEvent("SpiritBridgeCreate", function(p3) -- line: 60
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), GameSound (copy)
        for _, v3 in p3.newBridgeInfo do
            if v3.creator == Players.LocalPlayer and v3.destinationLocation then
                AudioManager:playAudio(GameSound.SPIRIT_BRIDGE_PROJECTILE_LAND, {
                    position = v3.destinationLocation
                })
            end

            p2:createBridge(v3.creator, v3.bridge, v3.destinationLocation)
        end
    end)
    default.Client:OnEvent("SpiritBridgeExit", function(p4) -- line: 70
        -- upvalues: p2 (copy)
        local v4 = p2.activeBridgeWalkerMap:get(p4.player)

        if v4 ~= nil then
            v4 = v4.bridge.id
        end

        if v4 ~= p4.bridgeId then
            return nil
        end

        p2:cleanBridgeWalker(p4.player)
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p5) -- line: 80
        -- upvalues: p2 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5.entityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        p2:cleanBridgeWalker(PlayerFromCharacter)
    end)
    default.Client:Get("EnteredSpiritBridge"):Connect(function(p6, p7) -- line: 87
        -- upvalues: p2 (copy), EntityUtil (copy)
        local v5 = EntityUtil:getEntity(p7)

        if not v5 then
            return nil
        end

        local v6 = p2.activeBridgeWalkerMap:get(p7)

        if v6 ~= nil then
            v6 = v6.maid
        end

        if not v6 then
            return nil
        end

        local v7 = p2.activeBridgeWalkerMap:get(p7)

        if v7 ~= nil then
            v7 = v7.bridge.id
        end

        if p6 ~= v7 then
            return nil
        end

        p2:enterSpiritForm(v5:getInstance(), p7, p6, v6)
    end)
    default.Client:OnEvent("SpiritArmorCast", function(p8) -- line: 110
        -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy)
        local v8 = p2.activeBridgeWalkerMap:get(p8.spiritPlayer)

        if (if v8 == nil then v8 else v8.bridge.id) == p8.bridgeId then
            v8.maid:DoCleaning()
            p2.activeBridgeWalkerMap:delete(p8.spiritPlayer)
        end

        local Character = p8.spiritPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        AudioManager:playAudio(GameSound.SPIRIT_BRIDGE_AOE_ACTIVATED, {
            rollOffMaxDistance = 70,
            looped = false,
            volumeMultiplier = 0.5,
            position = Character,
            parent = p8.spiritPlayer
        })
    end)
end

function self.createBridge(p9, p10, p11, p12) -- line: 137
    -- upvalues: RuntimeLib (copy), SetUtil (copy), AudioManager (copy), Maid (copy), scaleModel (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BalanceFile (copy), BLOCK_SIZE (copy), PlayerEntity (copy), EntityUtil (copy), IgnisUtil (copy), default (copy), GameSound (copy), SPIRIT_BRIDGE_DURATION (copy)
    local v9 = p10 == Players.LocalPlayer
    local Character = p10.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame.Position
        end
    end

    if Character == nil then
        return nil
    end

    local t4 = {}
    local v10 = Maid.new()
    local v11 = true
    local SPIRIT_ARMOR_DELAY

    v10:GiveTask(function() -- line: 155
        -- upvalues: p9 (copy), t4 (copy), v11 (ref), SPIRIT_ARMOR_DELAY (ref)
        for v12, v13 in t4 do
            local _ = v12 - 1

            p9:destroySpiritBridge(v13, SPIRIT_ARMOR_DELAY)
        end

        table.clear(t4)
        v11 = false
    end)

    if p9.activeBridgeWalkerMap:get(p10) ~= nil then
        p9:cleanBridgeWalker(p10)
    end

    local v14 = Maid.new()

    v10:GiveTask(v14)
    p9.activeBridgeWalkerMap:set(p10, {
        maid = v10,
        bridge = p11
    })
    SPIRIT_ARMOR_DELAY = BalanceFile.SPIRIT_ARMOR_DELAY

    local t5 = {}
    local n1 = 0
    local v15 = false

    while true do
        local v16 = n1

        if v15 then
            n1 += 1
            v16 = n1
        else
            v15 = true
        end

        if not (n1 < #p11.bridgeSegments and v11) then
            break
        end

        local v17 = p11.bridgeSegments[n1 + 1]
        local v19 = p9:makePart(v17, p10 == Players.LocalPlayer)

        table.insert(t4, v19)
        t5[v17] = v19

        if p10 == Players.LocalPlayer then
            v14:GiveTask(v19.Touched:Connect(function(p13) -- line: 200
                -- upvalues: p9 (copy), p11 (copy), v11 (ref), v16 (ref), RuntimeLib (copy), Players (copy), PlayerEntity (copy), EntityUtil (copy), default (copy)
                if not v11 or not p13 or not p13.Parent then
                    return nil
                end

                local v20 = EntityUtil:getEntity(p13.Parent)

                if not RuntimeLib.instanceof(v20, PlayerEntity) or v20:getPlayer() ~= Players.LocalPlayer or not v20:isAlive() or p9.recentlyTouchedBridge:has(Players.LocalPlayer.UserId) then
                    return nil
                end

                default.Client:Get("SpiritBridgeEnter"):SendToServer(p11.id, v16)
                p9.recentlyTouchedBridge:add(Players.LocalPlayer.UserId)
            end))
            task.wait(0.1)
            n1 = v16
        else
            task.wait(0.1)
        end
    end

    if p12 then
        local Projectiles = ReplicatedStorage.Assets:FindFirstChild("Projectiles")

        if Projectiles ~= nil then
            Projectiles = Projectiles:FindFirstChild("spirit_bridge")

            if Projectiles ~= nil then
                Projectiles = Projectiles:Clone()
            end
        end

        local v22 = if Projectiles == nil then Projectiles else Projectiles.PrimaryPart
        local v23 = t4[1]

        if Projectiles and v22 and v23 then
            Projectiles.Parent = Workspace
            v22.Anchored = true
            v22.CanCollide = false
            v22.CanQuery = false
            scaleModel(Projectiles, 2)

            local _CFrame = CFrame
            local v25 = Vector3.new(0, BLOCK_SIZE * 2, 0)

            Projectiles:PivotTo(_CFrame.lookAt(p12 + v25, v23:GetPivot().Position))

            local v26 = AudioManager:playAudio(GameSound.SPIRIT_BRIDGE_LOOP, {
                volumeMultiplier = 1,
                rollOffMaxDistance = 80,
                looped = true,
                position = p12,
                parent = Projectiles
            })

            v10:GiveTask(function() -- line: 266
                -- upvalues: v26 (copy)
                if v26 ~= nil then
                    v26:Stop()
                end

                if v26 ~= nil then
                    v26:Destroy()
                end
            end)
            v10:GiveTask(Projectiles)
        end
    end

    task.spawn(function() -- line: 280
        -- upvalues: p9 (copy), p10 (copy), p11 (copy), v11 (ref), t5 (copy), v9 (copy), SetUtil (copy), IgnisUtil (copy)
        if v9 then
            return nil
        end

        local t6 = {}

        while true do
            local v27 = task.wait(0.2)

            if v27 ~= 0 and v27 == v27 then
                v27 = v27 and v11
            end

            local Character, v28

            if v27 == 0 then
                v28 = true
            elseif v27 == v27 and v27 then
                Character = p10.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart

                    if Character ~= nil then
                        Character = Character:GetPivot().Position
                    end
                end

                v28 = false
            else
                v28 = true
            end

            if v28 then
                break
            end

            if Character then
                local v29 = IgnisUtil:getContainingBridgeSegments(Character, p11.bridgeSegments, (Vector3.new(35, 20, 35)))

                for _, v30 in v29 do
                    local v31 = t5[v30]

                    if if v31 == nil then v31 else v31.Parent then
                        t6[v30] = true
                        p9:toggleBridgeSegmentVisibility(v31, false, true)
                    end
                end

                local t7 = {}

                for _, v32 in v29 do
                    t7[v32] = true
                end

                for _, v33 in SetUtil.values(t6) do
                    if t7[v33] == nil then
                        t6[v33] = nil

                        local v34 = t5[v33]

                        if if v34 == nil then v34 else v34.Parent then
                            p9:toggleBridgeSegmentVisibility(v34, false, false)
                        end
                    end
                end
            end
        end
    end)
    task.delay(SPIRIT_BRIDGE_DURATION + SPIRIT_ARMOR_DELAY, function() -- line: 340
        -- upvalues: p9 (copy), p10 (copy), p11 (copy)
        local v35 = p9.activeBridgeWalkerMap:get(p10)

        if v35 ~= nil then
            v35 = v35.bridge.id
        end

        if v35 ~= p11.id then
            return nil
        end

        p9:cleanBridgeWalker(p10)
    end)
end

function self.makePart(p14, p15, p16) -- line: 352
    -- upvalues: make (copy), Workspace (copy)
    local v36 = make("Part", {
        CastShadow = false,
        Anchored = true,
        Size = p15.size,
        CFrame = p15.cframe,
        CanCollide = p16,
        CanQuery = p16,
        TopSurface = Enum.SurfaceType.Smooth,
        Material = Enum.Material.Glass,
        Color = Color3.fromRGB(165, 165, 165),
        Transparency = p16 and 0.6 or 1,
        Parent = Workspace
    })

    p14:toggleBridgeSegmentVisibility(v36, p16, p16)

    return v36
end

function self.toggleBridgeSegmentVisibility(p17, p18, p19, p20) -- line: 369
    -- upvalues: ReplicatedStorage (copy), TweenService (copy)
    local v37 = p17.bridgeSegmentInfo[p18]

    if (if v37 == nil then v37 else v37.enabled) == p20 then
        return nil
    end

    if not v37 then
        v37 = {
            setup = false,
            enabled = p20
        }
        p17.bridgeSegmentInfo[p18] = v37

        local connection

        connection = p18.AncestryChanged:Connect(function() -- line: 390
            -- upvalues: p17 (copy), p18 (copy), connection (ref)
            if p18.Parent then
                return
            end

            p17.bridgeSegmentInfo[p18] = nil
            connection:Disconnect()
        end)
    end

    v37.enabled = p20

    if not v37.setup and p20 then
        v37.setup = true

        local Children = ReplicatedStorage.Assets.Misc.SpiritBridge:Clone():GetChildren()

        local function v38(p21) -- line: 404
            -- upvalues: p18 (copy), p19 (copy)
            if not p19 then
                if p21:IsA("ParticleEmitter") then
                    p21.Rate /= 15

                    local Keypoints = p21.Transparency.Keypoints

                    local function v39(p22) -- line: 411
                        local Time = p22.Time
                        local v40 = 1 - (1 - p22.Value) / 4
                        local Envelope = p22.Envelope

                        if Envelope == nil then
                            Envelope = 0
                        end

                        return NumberSequenceKeypoint.new(Time, v40, Envelope / 4)
                    end

                    local v42 = table.create(#Keypoints)

                    for v43, v44 in Keypoints do
                        local _ = v43 - 1
                        local Time = v44.Time
                        local v45 = 1 - (1 - v44.Value) / 4
                        local Envelope = v44.Envelope

                        if Envelope == nil then
                            Envelope = 0
                        end

                        v42[v43] = NumberSequenceKeypoint.new(Time, v45, Envelope / 4)
                    end

                    p21.Transparency = NumberSequence.new(v42)
                end

                if p21:IsA("Beam") then
                    local Keypoints = p21.Transparency.Keypoints

                    local function v46(p23) -- line: 430
                        local Time = p23.Time
                        local v47 = 1 - (1 - p23.Value) / 4
                        local Envelope = p23.Envelope

                        if Envelope == nil then
                            Envelope = 0
                        end

                        return NumberSequenceKeypoint.new(Time, v47, Envelope / 4)
                    end

                    local v49 = table.create(#Keypoints)

                    for v50, v51 in Keypoints do
                        local _ = v50 - 1
                        local Time = v51.Time
                        local v52 = 1 - (1 - v51.Value) / 4
                        local Envelope = v51.Envelope

                        if Envelope == nil then
                            Envelope = 0
                        end

                        v49[v50] = NumberSequenceKeypoint.new(Time, v52, Envelope / 4)
                    end

                    p21.Transparency = NumberSequence.new(v49)
                end
            end

            p21.Parent = p18
        end

        for v53, v54 in Children do
            v38(v54, v53 - 1, Children)
        end
    end

    local t9 = {
        p18
    }
    local v55 = #t9
    local Descendants = p18:GetDescendants()

    table.move(Descendants, 1, #Descendants, v55 + 1, t9)

    local function v56(p24) -- line: 459
        -- upvalues: p19 (copy), p20 (copy), TweenService (copy)
        if p24:IsA("Decal") or p24:IsA("BasePart") then
            local InitialTransparency = p24:GetAttribute("InitialTransparency")

            if InitialTransparency == 0 then
                p24:SetAttribute("InitialTransparency", p24.Transparency)
                p24.Transparency = 1
            elseif InitialTransparency ~= InitialTransparency or InitialTransparency == "" or not InitialTransparency then
                p24:SetAttribute("InitialTransparency", p24.Transparency)
                p24.Transparency = 1
            end

            local InitialTransparency2 = p24:GetAttribute("InitialTransparency")

            if not p19 then
                InitialTransparency2 = 1 - (1 - InitialTransparency2) / 4
            end

            local v57 = TweenInfo.new(1)

            if not p20 then
                InitialTransparency2 = 1
            end

            TweenService:Create(p24, v57, {
                Transparency = InitialTransparency2
            }):Play()
        end

        if p24:IsA("ParticleEmitter") then
            p24.Enabled = p20
        end

        if p24:IsA("Beam") then
            p24.Enabled = p20
        end
    end

    for v58, v59 in t9 do
        v56(v59, v58 - 1, t9)
    end
end

function self.destroySpiritBridge(_, p26, p27) -- line: 485
    -- upvalues: TweenService (copy)
    local Children = p26:GetChildren()

    local function v60(p28) -- line: 487
        -- upvalues: p27 (copy), TweenService (copy)
        if p28:IsA("Decal") then
            TweenService:Create(p28, TweenInfo.new(p27), {
                Transparency = 1
            }):Play()
        end
    end

    for v61, v62 in Children do
        v60(v62, v61 - 1, Children)
    end

    TweenService:Create(p26, TweenInfo.new(p27 - 1), {
        Transparency = 1
    }):Play()
    task.delay(p27, function() -- line: 500
        -- upvalues: p26 (copy)
        if p26 then
            p26:Destroy()
        end
    end)
end

function self.enterSpiritForm(p29, p30, p31, p32, p33) -- line: 506
    -- upvalues: Flamework (copy), AnimationUtil (copy), AudioManager (copy), src (copy), Players (copy), TweenService (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), EntityUtil (copy), IgnisUtil (copy), default (copy), GameSound (copy), SpiritBridgeProgressApp (copy)
    local v63 = p30 == Players.LocalPlayer.Character

    for _, descendant in p30:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Transparency < 0.5 then
            local SpiritTransparency = descendant:GetAttribute("SpiritTransparency")
            local v64 = SpiritTransparency

            if SpiritTransparency == nil then
                local Transparency = descendant.Transparency

                v64 = Transparency
                descendant:SetAttribute("SpiritTransparency", Transparency)
            end

            local Material = descendant.Material

            TweenService:Create(descendant, TweenInfo.new(0.1), {
                Transparency = 0.369
            }):Play()
            descendant.Material = Enum.Material.ForceField
            p33:GiveTask(function() -- line: 522
                -- upvalues: descendant (copy), v64 (ref), Material (copy), TweenService (copy), BalanceFile (copy)
                if descendant.Parent then
                    TweenService:Create(descendant, TweenInfo.new(BalanceFile.SPIRIT_ARMOR_DELAY), {
                        Transparency = v64
                    }):Play()
                    descendant.Material = Material
                end
            end)
        end

        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
            descendant.Enabled = true
            p33:GiveTask(function() -- line: 534
                -- upvalues: descendant (copy)
                descendant.Enabled = false
            end)
        end
    end

    if v63 then
        local v65 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.ROBLOX_GHOST_FLOATING))

        p33:GiveTask(function() -- line: 543
            -- upvalues: v65 (copy)
            if not v65 then
                return nil
            end

            v65:Stop()
            v65:Destroy()
        end)

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("Animate")

            if Character ~= nil then
                Character = Character:FindFirstChild("walk")

                if Character ~= nil then
                    Character = Character:FindFirstChild("WalkAnim")
                end
            end
        end

        if Character then
            local AnimationId = Character.AnimationId

            Character.AnimationId = GameAnimationUtil:getAssetId(AnimationType.ROBLOX_GHOST_WALK)

            local Character2 = Character

            p33:GiveTask(function() -- line: 564
                -- upvalues: AnimationId (copy), Character2 (copy)
                Character2.AnimationId = AnimationId
            end)
        end

        local Character2 = Players.LocalPlayer.Character

        if Character2 ~= nil then
            Character2 = Character2:FindFirstChild("Animate")

            if Character2 ~= nil then
                Character2 = Character2:FindFirstChild("run")

                if Character2 ~= nil then
                    Character2 = Character2:FindFirstChild("RunAnim")
                end
            end
        end

        if Character2 then
            local AnimationId = Character2.AnimationId

            Character.AnimationId = GameAnimationUtil:getAssetId(AnimationType.ROBLOX_GHOST_RUN)

            local Character3 = Character2

            p33:GiveTask(function() -- line: 582
                -- upvalues: AnimationId (copy), Character3 (copy)
                Character3.AnimationId = AnimationId
            end)
        end

        p33:GiveTask(ClientSyncEvents.PerformCombat:connect(function(p34) -- line: 586
            p34:setCancelled(true)
        end))
        p33:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(SpiritBridgeProgressApp, {
            character = p30
        })))

        local v67 = AudioManager:playAudio(GameSound.SPIRIT_BRIDGE_LOOP, {
            volumeMultiplier = 0.9,
            looped = true,
            parent = Players.LocalPlayer.Character
        })

        p33:GiveTask(function() -- line: 597
            -- upvalues: v67 (copy), AudioManager (copy)
            if v67 then
                AudioManager:tweenAudioVolume(v67, 0, 2)
                task.delay(2.5, function() -- line: 600
                    -- upvalues: v67 (copy)
                    v67:Stop()
                    v67:Destroy()
                end)
            end
        end)

        local v68 = EntityUtil:getEntity(p31)

        if v68 == nil then
            return nil
        end

        local v69 = v68:getHumanoid()

        if v69 ~= nil then
            v69 = v69.Touched:Connect(function(p35) -- line: 612
                -- upvalues: p29 (copy), v68 (copy), EntityUtil (copy), default (copy)
                if not p35 or not p35.Parent then
                    return nil
                end

                local v70 = EntityUtil:getEntity(p35.Parent)

                if not (if v70 == nil then v70 else v70:isAlive()) or not EntityUtil:entityReceivesHealingAsPlayer(v70) or v68:canAttack(v70) or p29.recentHealAttempts:has(v70:getInstance()) then
                    return nil
                end

                default.Client:Get("AttemptSpiritHeal"):SendToServer({
                    healedEntity = v70:getInstance()
                })
                p29.recentHealAttempts:add(v70:getInstance())
            end)
        end

        p33:GiveTask(function() -- line: 644
            -- upvalues: v69 (ref)
            if v69 == nil then
                return nil
            end

            v69:Disconnect()
        end)
    end

    task.delay(IgnisUtil.MAX_BRIDGE_LIFETIME, function() -- line: 652
        -- upvalues: p29 (copy), p31 (copy), p32 (copy), p33 (copy)
        local v71 = p29.activeBridgeWalkerMap:get(p31)

        if (if v71 == nil then v71 else v71.bridge.id) ~= p32 then
            return nil
        end

        if v71 ~= nil then
            v71.maid:DoCleaning()
        end

        if p33 ~= nil then
            p33:DoCleaning()
        end

        p29.activeBridgeWalkerMap:delete(p31)
    end)
end

function self.cleanBridgeWalker(p36, p37) -- line: 670
    local v72 = p36.activeBridgeWalkerMap:get(p37)

    if v72 == nil then
        return false
    end

    v72.maid:DoCleaning()
    p36.activeBridgeWalkerMap:delete(p37)

    return true
end

KnitClient.CreateController(self.new())

return nil
