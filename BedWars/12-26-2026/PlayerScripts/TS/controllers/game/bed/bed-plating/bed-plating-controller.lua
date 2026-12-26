-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager, StringUtil, WatchPlayer = out.RandomUtil, out.AudioManager, out.StringUtil, out.WatchPlayer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage = services.CollectionService, services.Players, services.ReplicatedStorage
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game-knit-controller").GameKnitController
local t1 = {
    GameSound.BED_PLATING_HIT_1,
    GameSound.BED_PLATING_HIT_2,
    GameSound.BED_PLATING_HIT_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "BedPlatingController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: GameType (copy), GameKnitController (copy)
    GameKnitController.constructor(p1, {
        GameType.BEDWARS,
        GameType.LB_ONEBLOCK,
        GameType.COMBINED_KIT,
        GameType.CUSTOM_KIT,
        GameType.MINE_WARS,
        GameType.OVERPOWERED
    })
    p1.Name = "BedPlatingController"
    p1.bedPlatingMaid = {}
    p1.bedPlatingModelMap = {}
end

function self.KnitStart(p2) -- line: 62
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 65
    -- upvalues: Flamework (copy), BlockEngine (copy), BlockEngineClientEvents (copy), RandomUtil (copy), AudioManager (copy), StringUtil (copy), WatchPlayer (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), ClientStore (copy), getQueueMeta (copy), BedPlatingUtil (copy), BedwarsImageId (copy), ItemType (copy), MatchState (copy), GamePlayerUtil (copy), default (copy), SharedSyncEvents (copy), GameSound (copy), EffectUtil (copy), GameKnitController (copy), t1 (copy)
    GameKnitController.onGameInit(p3)
    task.spawn(function() -- line: 67
        -- upvalues: KnitClient2 (copy), getQueueMeta (copy), BedPlatingUtil (copy), GameSound (copy), t1 (copy)
        local v4, v5 = KnitClient2.Controllers.MatchController:getQueueTypeAsync():await()

        if not v4 then
            return
        end

        local disabledFeatures = getQueueMeta(v5).disabledFeatures

        if disabledFeatures ~= nil then
            disabledFeatures = disabledFeatures.disableBedPlating
        end

        if disabledFeatures then
            return nil
        end

        local PreloadController = KnitClient2.Controllers.PreloadController
        local t5 = {}
        local t6 = {}
        local v6 = #t6
        local v7 = #t1

        table.move(t1, 1, v7, v6 + 1, t6)

        local v8 = v6 + v7

        t6[v8 + 1] = GameSound.BED_PLATING_BREAK_PLAYER
        t6[v8 + 2] = GameSound.BED_PLATING_BREAK_NATURAL
        t5.sounds = t6
        PreloadController:runPreload(t5)
        BedPlatingUtil.setupBedPlating()
    end)
    BlockEngineClientEvents.DamageBlockEffect:connect(function(p4) -- line: 93
        -- upvalues: p3 (copy), BlockEngine (copy), RandomUtil (copy), AudioManager (copy), ItemType (copy), t1 (copy)
        if p4.blockType ~= ItemType.BED then
            return nil
        end

        local v9 = BlockEngine:getWorldPosition(p4.blockPosition)

        if p3.bedPlatingModelMap[v9] ~= nil then
            p4.audioPlayer = AudioManager:createAudioPlayer(RandomUtil.fromList(unpack(t1)))
        else
            local v10 = BlockEngine:getStore():getBlockAt(p4.blockPosition)

            if not v10 or v10.Name ~= ItemType.BED then
                return nil
            end

            local Position = v10.Position

            if p3.bedPlatingModelMap[Position] ~= nil then
                p4.audioPlayer = AudioManager:createAudioPlayer(RandomUtil.fromList(unpack(t1)))
            end
        end
    end)

    local function v11(p5) -- line: 132
        -- upvalues: p3 (copy), Maid (copy), ClientStore (copy), BedPlatingUtil (copy)
        local v12 = Maid.new()

        p3.bedPlatingMaid[p5.Position] = v12

        local id = p5:GetAttribute("id")

        ClientStore:dispatch({
            type = "BedwarsSetBedStatus",
            teamId = string.split(id, "_")[1],
            bedStatus = BedPlatingUtil.BedStatus.BED_PLATING_ACTIVE
        })
    end

    WatchPlayer(function(p6, _) -- line: 146
        -- upvalues: v11 (copy), KnitClient (copy), CollectionService (copy), Players (copy), MatchState (copy)
        if Players.LocalPlayer.UserId ~= p6.UserId or KnitClient.Controllers.MatchController:getMatchState() ~= MatchState.RUNNING then
            return nil
        end

        local v14 = KnitClient.Controllers.MatchController:getQueueMeta()

        if v14 ~= nil then
            v14 = v14.disabledFeatures

            if v14 ~= nil then
                v14 = v14.disableBedPlating
            end
        end

        if v14 then
            return nil
        end

        for v15, v16 in (CollectionService:GetTagged("bed")) do
            local _ = v15 - 1

            v11(v16)
        end
    end)
    default.Client:Get("AddBedPlating"):Connect(function(p8) -- line: 173
        -- upvalues: v11 (copy)
        v11(p8)
    end)
    default.Client:Get("RemoveBedPlating"):Connect(function(p9) -- line: 177
        -- upvalues: p3 (copy), AudioManager (copy), ClientStore (copy), BedPlatingUtil (copy), GameSound (copy)
        local bedPosition = p9.bed.Position
        local v17 = p3.bedPlatingMaid[bedPosition]

        if v17 ~= nil then
            v17:DoCleaning()
        end

        if not p9.playerBroken then
            AudioManager:playAudio(GameSound.BED_PLATING_BREAK_NATURAL, {
                position = bedPosition
            })
        end

        local id = p9.bed:GetAttribute("id")

        ClientStore:dispatch({
            type = "BedwarsSetBedStatus",
            teamId = string.split(id, "_")[1],
            bedStatus = BedPlatingUtil.BedStatus.BED_ALIVE
        })
    end)
    SharedSyncEvents.BedPlatingDestroyed:connect(function(p10) -- line: 197
        -- upvalues: p3 (copy), Flamework (copy), AudioManager (copy), StringUtil (copy), KnitClient (copy), KnitClient2 (copy), ReplicatedStorage (copy), BedwarsImageId (copy), ItemType (copy), GamePlayerUtil (copy), GameSound (copy), EffectUtil (copy)
        local bedPosition = p10.bed.Position

        AudioManager:playAudio(GameSound.BED_PLATING_BREAK_PLAYER, {
            position = bedPosition
        })

        local v19 = p3.bedPlatingModelMap[bedPosition]

        if v19 then
            p3:fullyBreakBedPlating(v19)
        end

        local clone = ReplicatedStorage.Assets.Effects.PulseEffect:Clone()

        clone.CFrame = CFrame.new(bedPosition)
        clone.Anchored = true
        clone.Parent = p10.bed
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 0.25
        })

        local id = p10.bed:GetAttribute("id")
        local v20 = string.split(id, "_")[1]
        local v21 = KnitClient.Controllers.TeamController:getTeamById(v20)

        if v21 ~= nil then
            v21 = v21.name
        end

        if v21 == nil then
            v21 = ""
        end

        local v22 = Flamework.resolveDependency("client/controllers/game/kill-feed/kill-feed-controller@KillFeedController")
        local t7 = {}
        local t8 = {
            name = GamePlayerUtil.getGamePlayer(p10.destroyer):getDisplayName(),
            userId = p10.destroyer.UserId
        }
        local v23 = KnitClient2.Controllers.TeamController:getPlayerTeam(p10.destroyer)

        t8.teamId = if v23 ~= nil then v23.id else v23
        t7.killer = t8
        t7.victim = {
            name = StringUtil.capitalizeFirstLetter(v21) .. " Bed Plating",
            teamId = v20,
            icon = BedwarsImageId.BED_PLATING_ACTIVE_ICON
        }
        t7.killIcons = { BedwarsImageId.STAT_UPGRADE_DESTRUCTION }
        t7.killPayout = {
            [ItemType.DIAMOND] = {
                amount = p10.diamondRewardAmount
            }
        }
        v22:addToKillFeed(t7)
    end)
end

function self.fullyBreakBedPlating(p11, p12) -- line: 253
    -- upvalues: v1 (copy)
    local Children = p12:GetChildren()

    local function v24(p13) -- line: 256
        -- upvalues: v1 (copy)
        return v1.includes(p13.Name, "Plate") and p13:IsA("MeshPart")
    end

    local t9 = {}
    local n1 = 0

    for v25, v26 in Children do
        local _ = v25 - 1

        if (v1.includes(v26.Name, "Plate") and v26:IsA("MeshPart")) == true then
            n1 += 1
            t9[n1] = v26
        end
    end

    for v27, v28 in t9 do
        local _ = v27 - 1

        p11:createBedPlatingDebris(v28)
        v28:Destroy()
    end

    local Border = p12:FindFirstChild("Border")

    if Border ~= nil then
        Border:Destroy()
    end
end

function self.createBedPlatingDebris(_, p15) -- line: 282
    -- upvalues: KnitClient2 (copy), Players (copy), BLOCK_SIZE (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    if not Character or (Character - p15.Position).Magnitude > BLOCK_SIZE * 15 then
        return nil
    end

    local v29 = false
    local n2 = 0

    while true do
        if v29 then
            n2 += 1
        else
            v29 = true
        end

        if n2 < 3 then
            KnitClient2.Controllers.BlockDebrisController:createDebris(p15.Position, Color3.fromRGB(120, 178, 212), Vector3.new(0, 0, 0), {
                material = Enum.Material.SmoothPlastic,
                size = Vector3.new(0.35, 0.6 + math.random() * 0.3, 0.6 + math.random() * 0.3)
            })
            continue
        end

        break
    end

    KnitClient2.Controllers.BlockDebrisController:createDebris(p15.Position, Color3.fromRGB(87, 149, 176), Vector3.new(0, 0, 0), {
        material = Enum.Material.Neon,
        size = Vector3.new(0.25, 0.2 + math.random() * 0.25, 0.2 + math.random() * 0.25)
    })
end

function self.breakBedPlate(p16, p17, p18) -- line: 321
    -- upvalues: RandomUtil (copy), v1 (copy), BedPlatingUtil (copy)
    local Children = p17:GetChildren()

    local function v36(p19) -- line: 323
        -- upvalues: v1 (copy)
        return v1.includes(p19.Name, "PlateR") and p19:IsA("MeshPart")
    end

    local t12 = {}
    local n3 = 0

    for v37, v38 in Children do
        local _ = v37 - 1

        if (v1.includes(v38.Name, "PlateR") and v38:IsA("MeshPart")) == true then
            n3 += 1
            t12[n3] = v38
        end
    end

    local Children2 = p17:GetChildren()

    local function v39(p20) -- line: 338
        -- upvalues: v1 (copy)
        return v1.includes(p20.Name, "PlateL") and p20:IsA("MeshPart")
    end

    local t13 = {}
    local n4 = 0

    for v40, v41 in Children2 do
        local _ = v40 - 1

        if (v1.includes(v41.Name, "PlateL") and v41:IsA("MeshPart")) == true then
            n4 += 1
            t13[n4] = v41
        end
    end

    if #t12 == 0 or #t13 == 0 then
        return nil
    end

    local v43 = math.floor(p18 / BedPlatingUtil.HEALTH_PER_PLATE_STAGE) + 1
    local v44 = #t12 - v43
    local v45 = #t13 - v43

    if v44 ~= 0 and v44 == v44 and v44 then
        local n5 = 0
        local v46 = false

        while true do
            if v46 then
                n5 += 1
            else
                v46 = true
            end

            if n5 < v44 then
                local v47 = RandomUtil.fromList(unpack(t12))

                p16:createBedPlatingDebris(v47)
                v47:Destroy()
                continue
            end

            break
        end
    end

    if v45 ~= 0 and v45 == v45 and v45 then
        local v48 = false
        local n6 = 0

        while true do
            if v48 then
                n6 += 1
            else
                v48 = true
            end

            if n6 < v45 then
                local v49 = RandomUtil.fromList(unpack(t13))

                p16:createBedPlatingDebris(v49)
                v49:Destroy()
                continue
            end

            break
        end
    end
end

function self.addBedPlatingModel(p21, p22, p23) -- line: 397
    -- upvalues: ReplicatedStorage (copy)
    local clone = ReplicatedStorage.Assets.Misc.BedPlating:Clone()
    local Bed = p22:FindFirstChild("Bed")

    if not Bed then
        return nil
    end

    local t14 = { Bed.CFrame:ToOrientation() }
    local BedPosition = Bed.Position

    clone:PivotTo(CFrame.new(BedPosition - Vector3.new(0, 0.415, 0)) * CFrame.Angles(t14[1], t14[2], t14[3]))
    clone.Parent = p22
    p23:GiveTask(function() -- line: 411
        -- upvalues: p21 (copy), p22 (copy), clone (copy)
        p21.bedPlatingModelMap[p22.Position] = nil
        task.delay(3, function() -- line: 415
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    p21.bedPlatingModelMap[p22.Position] = clone
end

KnitClient.CreateController(self.new())

return nil
