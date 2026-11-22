-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ConquerorBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "conqueror-balance").ConquerorBalance
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local t1 = {
    [ItemType.DAMAGE_BANNER] = Color3.fromRGB(255, 113, 78),
    [ItemType.HEAL_BANNER] = Color3.fromRGB(112, 189, 92),
    [ItemType.DEFENSE_BANNER] = Color3.fromRGB(80, 137, 188)
}
local v1 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
local v2 = TweenInfo.new(0.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
local v3 = TweenInfo.new(1, Enum.EasingStyle.Bounce, Enum.EasingDirection.InOut)
local BannerPoint, BannerConnection = ReplicatedStorage.Assets.Effects.BannerPoint, ReplicatedStorage.Assets.Effects.BannerConnection
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 53
        return "FlagManController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 59
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 63
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FlagManController"
    p1.flagViewMap = {}
    p1.beamMap = {}
    p1.playerBeamMap = {}
    p1.beamTickRate = 1
    p1.tickAccumulator = 0
    p1.audioIsLooping = false
    p1.audioLoopMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 74
    -- upvalues: WatchCollectionTag (copy), CollectionService (copy), Players (copy)
    p2:startBeamTicker()
    WatchCollectionTag("flag-kit", function(p3) -- line: 76
        -- upvalues: p2 (copy)
        p2:hideFlagForAnimation(p3)

        if p2:isClientPrediction(p3) then
            return
        end

        local v6 = p2:animateFlag(p3)

        if not v6 then
            return nil
        end

        local v7 = p2:createRadius(p3)
        local v8 = p2:createPointLight(p3)

        p2:playFlagDropSound(p3)
        p2:playFlagShockwave(p3)

        local t5 = {
            radius = v7,
            flagClone = v6,
            pointLight = v8
        }

        if not p2:isFriendlyFlag(p3) then
            t5.teamIndicator = p2:createTeamIndicator(p3)
        end

        p2.flagViewMap[p3] = t5
    end)
    CollectionService:GetInstanceRemovedSignal("flag-kit"):Connect(function(p4) -- line: 101
        -- upvalues: p2 (copy), Players (copy)
        if p2:isClientPrediction(p4) then
            return
        end

        local v9 = p2.flagViewMap[p4]

        if if v9 == nil then v9 else v9.radius then
            v9.radius:Destroy()
        end

        if if v9 == nil then v9 else v9.teamIndicator then
            v9.teamIndicator:Destroy()
        end

        if if v9 == nil then v9 else v9.flagClone then
            v9.flagClone:Destroy()
        end

        if if v9 == nil then v9 else v9.pointLight then
            v9.pointLight:Destroy()
        end

        local Players2 = Players:GetPlayers()

        local function v10(p5) -- line: 134
            -- upvalues: p4 (copy), p2 (copy)
            local v11 = p2.playerBeamMap[p5]

            if v11 then
                local v12 = v11[p4]

                if v12 then
                    local function v13(p6) -- line: 141
                        p6.Parent = nil
                        p6:Destroy()
                    end

                    for v14, v15 in v12 do
                        local _ = v14 - 1

                        v15.Parent = nil
                        v15:Destroy()
                    end

                    if p2:isLocalPlayer(p5) and p2.audioIsLooping then
                        p2.audioLoopMaid:DoCleaning()
                        p2.audioIsLooping = false
                    end
                end
            end
        end

        for v16, player in Players2 do
            v10(player, v16 - 1, Players2)
        end

        p2.flagViewMap[p4] = nil
    end)
end

function self.createRadius(_, p8) -- line: 163
    -- upvalues: make (copy), TweenService (copy), Workspace (copy), ConquerorBalance (copy), BLOCK_SIZE (copy), t1 (copy), v1 (copy), v2 (copy)
    local v17 = t1[p8.Name]
    local t6 = {
        Name = "RadiusCircle",
        Size = Vector3.new(0.2, 0, 0),
        Parent = Workspace,
        CFrame = CFrame.new(p8.Position) - Vector3.new(0, BLOCK_SIZE / 2, 0)
    }

    t6.Orientation = Vector3.new(0, 0, 90)
    t6.Shape = Enum.PartType.Cylinder
    t6.Color = v17
    t6.Transparency = 0
    t6.CastShadow = false
    t6.Material = Enum.Material.ForceField
    t6.Reflectance = 0
    t6.Anchored = true
    t6.CanCollide = false
    t6.CanTouch = false
    t6.CanQuery = false

    local v20 = make("Part", t6)
    local v21 = TweenService:Create(v20, v1, {
        Size = Vector3.new(0.2, ConquerorBalance.CONQUEROR_FLAG_RADIUS, ConquerorBalance.CONQUEROR_FLAG_RADIUS)
    })

    v21:Play()

    local connection

    connection = v21.Completed:Connect(function() -- line: 191
        -- upvalues: v20 (copy), connection (ref), TweenService (copy), ConquerorBalance (copy), v2 (copy)
        TweenService:Create(v20, v2, {
            Size = Vector3.new(0.5, ConquerorBalance.CONQUEROR_FLAG_RADIUS, ConquerorBalance.CONQUEROR_FLAG_RADIUS),
            Position = Vector3.new(v20.Position.X, v20.Position.Y + 0.25 + 0.1, v20.Position.Z)
        }):Play()
        connection:Disconnect()
    end)

    return v20
end

function self.createTeamIndicator(_, p10) -- line: 200
    -- upvalues: make (copy), Workspace (copy), BedwarsImageId (copy)
    return make("BillboardGui", {
        AlwaysOnTop = true,
        MaxDistance = 100,
        StudsOffset = Vector3.new(0, 7, 0),
        Parent = Workspace,
        Adornee = p10,
        Size = UDim2.fromScale(1, 1),
        Children = {
            make("ImageLabel", {
                BackgroundTransparency = 1,
                Image = BedwarsImageId.SKULL_VECTOR_ICON,
                Size = UDim2.fromScale(1, 1),
                ScaleType = Enum.ScaleType.Fit
            })
        }
    })
end

function self.animateFlag(_, p12) -- line: 216
    -- upvalues: default (copy), CollectionService (copy), TweenService (copy), Workspace (copy), BLOCK_SIZE (copy), v3 (copy)
    local clone = p12:Clone()

    CollectionService:RemoveTag(clone, "flag-kit")

    local v23 = clone:WaitForChild("Banner", 5)

    if v23 then
        v23.Transparency = 0
        v23.Position = p12.Position + Vector3.new(0, 40, 0)

        local CFramePosition = p12.CFrame.Position
        local v25 = Vector3.new(0, BLOCK_SIZE / 2, 0)

        TweenService:Create(v23, v3, {
            CFrame = CFrame.new(CFramePosition + v25)
        }):Play()

        local Children = v23:GetChildren()

        local function v26(p13) -- line: 240
            p13.Transparency = 0
        end

        for v27, v28 in Children do
            local _ = v27 - 1

            v28.Transparency = 0
        end

        v23.Parent = Workspace

        return v23
    end

    default.Warn("Timed out waiting for " .. clone:GetFullName() .. ".Banner")
    clone:Destroy()

    return nil
end

function self.createPointLight(_, p15) -- line: 249
    -- upvalues: Workspace (copy), EffectUtil (copy), t1 (copy), BannerPoint (copy)
    local clone = BannerPoint:Clone()

    clone.CFrame = CFrame.new(p15.Position)
    clone.Anchored = true
    clone.CanCollide = false

    local v29 = t1[p15.Name]

    clone.Point.Cubes.Color = ColorSequence.new(v29)
    clone.Point.Gradient.Color = ColorSequence.new(v29)
    clone.Point.PointLight.Color = v29
    clone.Point.Shine.Color = ColorSequence.new(v29)
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil)

    return clone
end

function self.playFlagDropSound(_, p17) -- line: 263
    -- upvalues: AudioManager (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.FLAG_DROP, {
        position = p17.Position
    })
end

function self.playBuffLoop(p18) -- line: 268
    -- upvalues: AudioManager (copy), GameSound (copy)
    local v30 = AudioManager:playAudio(GameSound.FLAG_BUFF, {
        position = nil,
        looped = true
    })

    p18.audioLoopMaid:GiveTask(v30)
end

function self.playFlagShockwave(_, p20) -- line: 275
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.FlagShockwave:Clone()

    clone.Parent = Workspace
    clone.CFrame = CFrame.new(p20.Position)
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 3
    })
end

function self.hideFlagForAnimation(_, p22) -- line: 283
    -- upvalues: default (copy)
    local v31 = p22:WaitForChild("Banner", 3)

    if not v31 then
        default.Warn("Timed out waiting for " .. p22:GetFullName() .. ".Banner")

        return nil
    end

    v31.Transparency = 1

    local Children = v31:GetChildren()

    local function v32(p23) -- line: 291
        p23.Transparency = 1
    end

    for v33, v34 in Children do
        local _ = v33 - 1

        v34.Transparency = 1
    end
end

function self.startBeamTicker(p24) -- line: 299
    -- upvalues: RunService (copy)
    RunService.Heartbeat:Connect(function(p25) -- line: 300
        -- upvalues: p24 (copy)
        p24.tickAccumulator += p25

        if p24.tickAccumulator >= p24.beamTickRate then
            for v35, _ in p24.flagViewMap do
                p24:createBeams(v35, (p24:getBeamEligibleEntities(v35)))
            end

            p24.tickAccumulator = 0
        end
    end)
end

function self.createBeams(p26, p27, p28) -- line: 315
    -- upvalues: default (copy), Workspace (copy), t1 (copy), BannerConnection (copy)
    local v37 = p26.beamMap[p27]
    local v38 = p26.flagViewMap[p27]

    local function v39(p29) -- line: 323
        -- upvalues: p26 (copy), p27 (copy), v37 (copy), v38 (copy), default (copy), Workspace (copy), t1 (copy), BannerConnection (copy)
        local v40 = v37

        if v37 ~= nil then
            v40 = table.find(v37, p29) ~= nil
        end

        local v41 = t1[p27.Name]

        if v40 then
            return
        end

        local Character = p29.Character

        if not Character then
            return nil
        end

        local clone = BannerConnection.Beam1:Clone()
        local clone2 = BannerConnection.Beam2:Clone()
        local v42 = Character:WaitForChild("UpperTorso", 5)

        if v42 ~= nil then
            v42 = v42:WaitForChild("BodyFrontAttachment", 10)
        end

        if not (v42 and Character:IsDescendantOf(Workspace)) then
            clone:Destroy()
            clone2:Destroy()

            return nil
        end

        local v43 = v38

        if v38 ~= nil then
            v43 = v38.pointLight
        end

        if not v43 then
            return
        end

        local v44 = v38.pointLight:WaitForChild("Point", 3)

        if not v44 then
            default.Warn("Timed out waiting for " .. v38.pointLight:GetFullName() .. ".Point")
            clone:Destroy()
            clone2:Destroy()

            return nil
        end

        if not Character:IsDescendantOf(Workspace) then
            clone:Destroy()
            clone2:Destroy()

            return nil
        end

        clone.Color = ColorSequence.new(v41)
        clone.Attachment0 = v44
        clone.Attachment1 = v42
        clone.Parent = if p26:isLocalPlayer(p29) then Workspace else v42
        clone2.Color = ColorSequence.new(v41)
        clone2.Attachment0 = v44
        clone2.Attachment1 = v42
        clone2.Parent = if p26:isLocalPlayer(p29) then Workspace else v42

        if p26:isLocalPlayer(p29) and not p26.audioIsLooping then
            p26.audioIsLooping = true
            p26:playBuffLoop()
        end

        local v46 = p26.playerBeamMap[p29]

        if v46 then
            local v47 = v46[p27]

            if v47 then
                table.insert(v47, clone)
                table.insert(v47, clone2)
            else
                v46[p27] = { clone, clone2 }
            end
        else
            local t10 = {}

            t10[p27] = { clone, clone2 }
            p26.playerBeamMap[p29] = t10
        end

        if p26:isLocalPlayer(p29) then
            local connection = Character.AncestryChanged:Connect(function() -- line: 407
                -- upvalues: p29 (copy), Character (copy), clone (copy), clone2 (copy), p26 (copy), p27 (copy), Workspace (copy)
                if Character:IsDescendantOf(Workspace) then
                    return nil
                end

                clone:Destroy()
                clone2:Destroy()

                local v48 = p26.playerBeamMap[p29]
                local v49

                if v48 ~= nil then
                    v49 = v48[p27]

                    if v49 ~= nil then
                        v49 = table.find(v49, clone) ~= nil
                    end
                else
                    v49 = v48
                end

                if not v49 then
                    return nil
                end

                v48[p27] = nil

                if next(v48) == nil then
                    p26.playerBeamMap[p29] = nil
                end

                local v50 = p26.beamMap[p27]

                if v50 then
                    local beamMap = p26.beamMap
                    local t11 = {}
                    local n1 = 0

                    for v51, v52 in v50 do
                        local _ = v51 - 1

                        if v52 ~= p29 == true then
                            n1 += 1
                            t11[n1] = v52
                        end
                    end

                    beamMap[p27] = t11
                end

                p26.audioLoopMaid:DoCleaning()
                p26.audioIsLooping = false
            end)

            clone.Destroying:Once(function() -- line: 458
                -- upvalues: connection (copy)
                return connection:Disconnect()
            end)
        end
    end

    for v53, v54 in p28 do
        v39(v54, v53 - 1, p28)
    end

    if v37 ~= nil then
        local function v55(p30) -- line: 471
            -- upvalues: p26 (copy), p27 (copy), p28 (copy)
            if table.find(p28, p30) ~= nil then
                return
            end

            local v56 = p26.playerBeamMap[p30]

            if v56 then
                local v57 = v56[p27]

                if v57 then
                    local function v58(p31) -- line: 483
                        p31.Parent = nil
                        p31:Destroy()
                    end

                    for v59, v60 in v57 do
                        local _ = v59 - 1

                        v60.Parent = nil
                        v60:Destroy()
                    end

                    if p26:isLocalPlayer(p30) and p26.audioIsLooping then
                        p26.audioLoopMaid:DoCleaning()
                        p26.audioIsLooping = false
                    end
                end
            end
        end

        for v61, v62 in v37 do
            v55(v62, v61 - 1, v37)
        end
    end

    p26.beamMap[p27] = p28
end

function self.getBeamEligibleEntities(p32, p33) -- line: 507
    -- upvalues: RuntimeLib (copy), ConquerorBalance (copy), PlayerEntity (copy), GameWorldUtil (copy)
    local v63 = p32.flagViewMap[p33]

    if not v63 then
        return {}
    end

    local t12 = {}
    local v64 = GameWorldUtil.getEntitiesWithinRadius(v63.radius.Position, ConquerorBalance.CONQUEROR_FLAG_RADIUS / 2)

    local function v65(p34) -- line: 516
        -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
        return RuntimeLib.instanceof(p34, PlayerEntity)
    end

    local t13 = {}
    local n2 = 0

    for v66, v67 in v64 do
        local _ = v66 - 1

        if RuntimeLib.instanceof(v67, PlayerEntity) == true then
            n2 += 1
            t13[n2] = v67
        end
    end

    local v68 = table.create(#t13)

    for v69, v70 in t13 do
        local _ = v69 - 1
        local t14 = {
            entity = v70
        }

        t14.distance = (v70:getInstance():GetPivot().Position - p33.Position).Magnitude
        v68[v69] = t14
    end

    local function v71(p35, p36) -- line: 545
        return p35.distance < p36.distance
    end

    table.sort(v68, v71)

    local n3 = 0

    local function v72(p37) -- line: 551
        -- upvalues: p32 (copy), p33 (copy), t12 (copy), n3 (ref), RuntimeLib (copy), ConquerorBalance (copy), PlayerEntity (copy)
        local v73 = n3

        if not (v73 < ConquerorBalance.CONQUEROR_FLAG_MAX_PLAYERS_BUFFED and RuntimeLib.instanceof(p37.entity, PlayerEntity) and p32:wasPlacedByTeammate(p37.entity:getPlayer(), p33)) then
            return
        end

        table.insert(t12, (p37.entity:getPlayer()))
        n3 += 1
    end

    for v75, v76 in v68 do
        v72(v76, v75 - 1, v68)
    end

    return t12
end

function self.wasPlacedByTeammate(_, p39, p40) -- line: 566
    local FlagTeam = p40:GetAttribute("FlagTeam")
    local Team = p39.Team

    if Team ~= nil then
        Team = Team.Name
    end

    return FlagTeam == Team
end

function self.isFriendlyFlag(_, p42) -- line: 574
    -- upvalues: Players (copy)
    local FlagTeam = p42:GetAttribute("FlagTeam")
    local Team = Players.LocalPlayer.Team

    if Team ~= nil then
        Team = Team.Name
    end

    return Team == FlagTeam
end

function self.isClientPrediction(_, p44) -- line: 582
    return p44:GetAttribute("ClientPlaced")
end

function self.isLocalPlayer(_, p46) -- line: 585
    -- upvalues: Players (copy)
    return p46.Character == Players.LocalPlayer.Character
end

KnitClient.CreateController(self.new())

return nil
