-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BackgroundMusicPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "background-music-priority").BackgroundMusicPriority
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "AllRandomKitController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AllRandomKitController"
    p1.draftMaid = Maid.new()
    p1.draftInitialized = false
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: KnitClient (copy), KnitController (copy), QueueType (copy), default (copy)
    KnitController.KnitStart(p2)

    local v3, v4 = KnitClient.Controllers.MatchController:getQueueTypeAsync():await()

    if not v3 or v4 ~= QueueType.ALL_RANDOM_KIT_TO4 then
        return nil
    end

    local v5, v6 = KnitClient.Controllers.MatchController:getCustomMatchConfigAsync():await()

    if not v5 or v6 ~= nil then
        default.Client:Get("CustomMatchStarted"):Connect(function(p3) -- line: 46
            -- upvalues: p2 (copy), QueueType (copy)
            local customMatchConfig = p3.customMatchConfig

            if customMatchConfig ~= nil then
                customMatchConfig = customMatchConfig.queueType
            end

            if customMatchConfig ~= QueueType.ALL_RANDOM_KIT_TO4 then
                return nil
            end

            p2:setupConnections()
        end)

        return nil
    end

    p2:setupConnections()
end

function self.setupConnections(p4) -- line: 60
    -- upvalues: KnitClient (copy), ClientStore (copy), MatchState (copy), default (copy)
    if KnitClient.Controllers.MatchController:getMatchState() ~= MatchState.PRE then
        return nil
    end

    default.Client:Get("ArkDraftDataUpdate"):Connect(function(p5) -- line: 64
        -- upvalues: p4 (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "SetARKDraft",
            data = p5
        })
        p4:initDraft()
    end)
    default.Client:Get("GetARKDraftData"):CallServerAsync():andThen(function(p6) -- line: 72
        -- upvalues: p4 (copy), ClientStore (copy)
        p4:initDraft()

        if not (if p6 == nil then p6 else p6.data) then
            return nil
        end

        ClientStore:dispatch({
            type = "SetARKDraft",
            data = p6.data
        })
    end)
end

function self.initDraft(p7) -- line: 88
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), ClientStore (copy), MatchState (copy)
    if KnitClient.Controllers.MatchController:getMatchState() ~= MatchState.PRE or ClientStore:getState().Game.kitSelectionEnded or p7.draftInitialized then
        return nil
    end

    p7.draftInitialized = true
    p7.draftMaid:GiveTask(function() -- line: 99
        -- upvalues: p7 (copy)
        p7.draftInitialized = false
    end)

    local v7 = ClientStore.changed:connect(function(p8, p9) -- line: 102
        -- upvalues: p7 (copy), MatchState (copy)
        if p8.Game ~= p9.Game and (p8.Game.matchState ~= MatchState.PRE or p8.Game.kitSelectionEnded) then
            p7:unmountUI()
        end
    end)

    p7.draftMaid:GiveTask(function() -- line: 109
        -- upvalues: v7 (copy)
        v7:disconnect()
    end)
    p7.draftMaid:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p10) -- line: 112
        -- upvalues: p7 (copy), MatchState (copy)
        if p10.customMatch then
            return nil
        end

        if p10.matchState == MatchState.PRE then
            p7:mountUI()
        else
            p7:unmountUI()
        end
    end))
    p7:mountUI()
end

function self.mountUI(p11) -- line: 124
    -- upvalues: Flamework (copy), RandomUtil (copy), KnitClient (copy), ClientStore (copy), BedwarsAppIds (copy), BackgroundMusicPriority (copy), GameSound (copy)
    p11:unmountUI()

    if ClientStore:getState().Game.kitSelectionEnded then
        return nil
    end

    local t4 = {
        GameSound.MATCH_MUSIC_FORGE
    }

    KnitClient.Controllers.BackgroundMusicController:startMusic(RandomUtil.randomArraySelectN(t4, 1)[1], BackgroundMusicPriority.MENU)
    p11.draftMaid:GiveTask(function() -- line: 131
        -- upvalues: KnitClient (copy)
        KnitClient.Controllers.BackgroundMusicController:stopMusic(2)
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.ALL_RANDOM_KIT_DRAFT_APP, {})
end

function self.unmountUI(p12) -- line: 136
    -- upvalues: Flamework (copy), AudioManager (copy), BedwarsAppIds (copy), GameSound (copy)
    if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.ALL_RANDOM_KIT_DRAFT_APP) then
        return
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.ALL_RANDOM_KIT_DRAFT_APP)
    AudioManager:playAudio(GameSound.PVP_ARENA_ROUND_END)
    p12.draftMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
