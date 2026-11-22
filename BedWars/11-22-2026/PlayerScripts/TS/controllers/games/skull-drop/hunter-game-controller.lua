-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local SKULL_COUNT_ATTRIBUTE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "headhunter", "skull-count").SKULL_COUNT_ATTRIBUTE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SkullDropHud = RuntimeLib.import(script, script.Parent, "ui", "hud", "skull-drop-hud").SkullDropHud
local SkullBillBoard = RuntimeLib.import(script, script.Parent, "ui", "skull-count-ui").SkullBillBoard
local t1 = {
    GameSound.SKULL_LOOP_1,
    GameSound.SKULL_LOOP_2,
    GameSound.SKULL_LOOP_3,
    GameSound.SKULL_LOOP_4
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "HunterGameController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.SKULL_DROP })
    p1.Name = "HunterGameController"
    p1.uiMaidMap = {}
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 48
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy), QueueType (copy), ItemType (copy), MatchState (copy), default (copy), GameSound (copy), SkullDropHud (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.SKULL_DROP_ITEM_MERGE,
            GameSound.SKULL_DROP_ITEM_PICKUP,
            GameSound.SKULL_DROP_SKULL_PICKUP
        }
    })
    default.Client:WaitFor("MatchStateEvent"):expect():Connect(function(p4, _, _) -- line: 52
        -- upvalues: p3 (copy), Flamework (copy), Players (copy), ClientStore (copy), QueueType (copy), MatchState (copy), SkullDropHud (copy)
        local queueType = ClientStore:getState().Game.queueType

        if p4 == MatchState.RUNNING and queueType == QueueType.SKULL_DROP then
            for _, player in Players:GetPlayers() do
                p3:setupPlayerBillboard(player)
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "SkullDropHud",
                app = SkullDropHud
            }, {})
        end
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p7) -- line: 65
        -- upvalues: p3 (copy), RuntimeLib (copy), PlayerEntity (copy), EntityUtil (copy)
        local v3 = EntityUtil:getEntity(p7.entityInstance)

        if not RuntimeLib.instanceof(v3, PlayerEntity) then
            return nil
        end

        p3:cleanPlayerBillBoard(v3:getPlayer())
    end)
    default.Client:Get("SkullUpdateEvent"):Connect(function(p8) -- line: 72
        -- upvalues: p3 (copy)
        p3:updatePlayerBillboard(p8.player)
        p3:updateHighlight(p8.player)
        p3:updateLoopingAudio(p8.player)
    end)

    local elapsed = os.clock()
    local n1 = 0

    ClientSyncEvents.ItemAdded:connect(function(p9) -- line: 79
        -- upvalues: elapsed (ref), n1 (ref), AudioManager (copy), ItemType (copy), GameSound (copy)
        if p9.item.Name ~= ItemType.HEADHUNT_SKULL then
            AudioManager:playAudio(GameSound.SKULL_DROP_ITEM_PICKUP)

            return
        end

        if os.clock() - elapsed < 2 then
            n1 += 1
        else
            n1 = 0
        end

        AudioManager:playAudio(GameSound.SKULL_DROP_SKULL_PICKUP, {
            playbackSpeedMultiplier = math.clamp(n1 / 10, 0, 1) * 0.15 + 0.95
        })
        elapsed = os.clock()
    end)
end

function self.setupPlayerBillboard(p10, p11) -- line: 96
    -- upvalues: Maid (copy)
    local v5 = Maid.new()

    if p10.uiMaidMap[p11] ~= nil then
        return nil
    end

    p11.CharacterAdded:Connect(function() -- line: 103
        -- upvalues: p10 (copy), p11 (copy)
        p10:updatePlayerBillboard(p11)
    end)
    p10.uiMaidMap[p11] = v5
    p10:updatePlayerBillboard(p11)
end

function self.getSkullCount(_, p13) -- line: 111
    -- upvalues: SKULL_COUNT_ATTRIBUTE (copy)
    local Attribute = p13:GetAttribute(SKULL_COUNT_ATTRIBUTE)

    if Attribute == nil then
        Attribute = 0
    end

    return Attribute
end

function self.updatePlayerBillboard(p14, p15) -- line: 118
    -- upvalues: src (copy), Players (copy), SkullBillBoard (copy)
    if p15 == Players.LocalPlayer then
        return nil
    end

    local v6 = p14.uiMaidMap[p15]
    local Character = p15.Character

    if Character ~= nil then
        Character = Character:WaitForChild("Head", 3)
    end

    if not (v6 and Character) then
        return nil
    end

    v6:DoCleaning()

    local v7 = p14:getSkullCount(p15)

    if v7 <= 0 then
        v6:DoCleaning()

        return nil
    end

    local v8 = src.mount(src.createElement("BillboardGui", {
        AlwaysOnTop = true,
        MaxDistance = 100,
        ExtentsOffset = Vector3.new(0, 7, 0),
        Size = UDim2.fromScale(5, 2.5)
    }, {
        src.createElement(SkullBillBoard, {
            amount = v7
        })
    }), Character)

    v6:GiveTask(function() -- line: 149
        -- upvalues: v8 (copy), src (copy)
        src.unmount(v8)
    end)
end

function self.cleanPlayerBillBoard(p16, p17) -- line: 153
    local v9 = p16.uiMaidMap[p17]

    if not v9 then
        return nil
    end

    v9:DoCleaning()
end

function self.updateHighlight(p18, p19) -- line: 162
    -- upvalues: make (copy), Players (copy)
    if p19 == Players.LocalPlayer then
        return nil
    end

    local Character = p19.Character

    if not Character then
        return nil
    end

    local SkullHighlight = Character:FindFirstChild("SkullHighlight")
    local v10 = p18:getSkullCount(p19)

    if not (v10 > 4) or SkullHighlight then
        if v10 < 4 and SkullHighlight ~= nil then
            SkullHighlight:Destroy()
        end
    else
        make("Highlight", {
            Name = "SkullHighlight",
            FillTransparency = 1,
            OutlineTransparency = 0,
            Parent = Character,
            OutlineColor = Color3.fromRGB(255, 120, 120),
            FillColor = Color3.fromRGB(255, 150, 150),
            DepthMode = Enum.HighlightDepthMode.Occluded
        })
    end
end

function self.updateLoopingAudio(p20, p21) -- line: 189
    -- upvalues: AudioManager (copy), t1 (copy)
    local v11 = p20:getSkullCount(p21)
    local Character = p21.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character:FindFirstChild("SkullLoopingSound")
        end
    end

    if v11 == 0 then
        if Character ~= nil then
            Character:Stop()
        end

        if Character ~= nil then
            Character:Destroy()
        end

        return nil
    end

    local v16 = t1[math.min(math.floor(v11 / 3), #t1 - 1) + 1]

    if (if Character == nil then Character else Character.Asset) == v16 then
        return nil
    end

    if Character ~= nil then
        Character:Destroy()
    end

    local t6 = {
        name = "SkullLoopingSound",
        rollOffMinDistance = 20,
        rollOffMaxDistance = 40,
        volume = 0.06,
        play = true,
        looping = true
    }
    local Character2 = p21.Character

    t6.parent = if Character2 ~= nil then Character2.PrimaryPart else Character2
    AudioManager:createAudioPlayer(v16, t6)
end

KnitClient.CreateController(self.new())

return nil
