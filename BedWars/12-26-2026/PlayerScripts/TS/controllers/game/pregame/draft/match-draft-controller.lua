-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, RandomUtil = out.AudioManager, out.RandomUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BackgroundMusicPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "background-music-priority").BackgroundMusicPriority
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "MatchDraftController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MatchDraftController"
    p1.draftMaid = Maid.new()
    p1.draftInitialized = false
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: KnitClient (copy), KnitController (copy), ClientStore (copy), QueueMeta (copy), default (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p3) -- line: 45
        -- upvalues: p2 (copy), KnitClient (copy), ClientStore (copy), QueueMeta (copy), default (copy)
        local _, v3 = KnitClient.Controllers.MatchController:getCustomMatchConfigAsync():await()
        local drafting = QueueMeta[p3].drafting

        if drafting ~= nil then
            drafting = drafting.enabled
        end

        if drafting and v3 == nil then
            default.Client:Get("MatchDraftDataUpdate"):Connect(function(p4) -- line: 56
                -- upvalues: p2 (copy), ClientStore (copy)
                ClientStore:dispatch({
                    type = "SetDraft",
                    data = p4
                })

                if not p2.draftInitialized then
                    p2:initDraft()
                end
            end)
            p2:requestDraftData()
        end
    end)
end

function self.requestDraftData(p5, p6) -- line: 70
    -- upvalues: KnitClient2 (copy), ClientStore (copy), MatchState (copy), default (copy), self (copy)
    local v4 = p6

    if p6 == nil then
        v4 = 0
    end

    default.Client:Get("GetMatchDraftData"):CallServerAsync():andThen(function(p7) -- line: 75
        -- upvalues: v4 (ref), p5 (copy), KnitClient2 (copy), ClientStore (copy), MatchState (copy), self (copy)
        if not p5.draftInitialized then
            p5:initDraft()
        end

        if not (if p7 == nil then p7 else p7.data) then
            if v4 < self.DRAFT_DATA_MAX_ATTEMPTS - 1 and KnitClient2.Controllers.MatchController:getMatchState() == MatchState.PRE then
                task.delay(self.DRAFT_DATA_RETRY_SECONDS, function() -- line: 85
                    -- upvalues: v4 (ref), p5 (copy)
                    p5:requestDraftData(v4 + 1)
                end)
            end

            return nil
        end

        ClientStore:dispatch({
            type = "SetDraft",
            data = p7.data
        })
    end)
end

function self.initDraft(p8) -- line: 98
    -- upvalues: KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), ClientStore (copy), MatchState (copy), GamePlayerUtil (copy)
    if p8.draftInitialized then
        return nil
    end

    p8.draftInitialized = true
    p8.draftMaid:GiveTask(function() -- line: 103
        -- upvalues: p8 (copy)
        p8.draftInitialized = false
    end)

    if KnitClient2.Controllers.MatchController:getMatchState() == MatchState.PRE then
        p8:mountUI(KnitClient2.Controllers.MapController:getMapName())
    end

    local v5 = ClientStore.changed:connect(function(p9, p10) -- line: 109
        -- upvalues: p8 (copy), MatchState (copy)
        if p9.Game ~= p10.Game and p9.Game.matchState ~= MatchState.PRE then
            p8:unmountUI()
        end
    end)

    p8.draftMaid:GiveTask(function() -- line: 116
        -- upvalues: v5 (copy)
        v5:disconnect()
    end)
    p8.draftMaid:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p11) -- line: 119
        -- upvalues: p8 (copy), KnitClient2 (copy), MatchState (copy)
        if p11.customMatch then
            return nil
        end

        if p11.matchState == MatchState.PRE then
            p8:mountUI(KnitClient2.Controllers.MapController:getMapName())
        else
            p8:unmountUI()
        end
    end))
    p8.draftMaid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("Spectator"):Connect(function() -- line: 129
        -- upvalues: p8 (copy), Players (copy), GamePlayerUtil (copy)
        if GamePlayerUtil.getGamePlayer(Players.LocalPlayer):isSpectator() then
            p8:unmountUI()
        end
    end))
end

function self.mountUI(p12, p13) -- line: 135
    -- upvalues: Flamework (copy), RandomUtil (copy), KnitClient (copy), Players (copy), BedwarsAppIds (copy), GamePlayerUtil (copy), BackgroundMusicPriority (copy), GameSound (copy)
    p12:unmountUI()

    if GamePlayerUtil.getGamePlayer(Players.LocalPlayer):isSpectator() then
        return nil
    end

    local t4 = {
        GameSound.MATCH_MUSIC_FORGE
    }

    KnitClient.Controllers.BackgroundMusicController:startMusic(RandomUtil.randomArraySelectN(t4, 1)[1], BackgroundMusicPriority.MENU)
    p12.draftMaid:GiveTask(function() -- line: 142
        -- upvalues: KnitClient (copy)
        KnitClient.Controllers.BackgroundMusicController:stopMusic(2)
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.MATCH_DRAFT_APP, {
        MapId = p13
    })
end

function self.unmountUI(p14) -- line: 149
    -- upvalues: Flamework (copy), AudioManager (copy), BedwarsAppIds (copy), GameSound (copy)
    if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.MATCH_DRAFT_APP) then
        return
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.MATCH_DRAFT_APP)
    AudioManager:playAudio(GameSound.PVP_ARENA_ROUND_END)
    p14.draftMaid:DoCleaning()
end

self.DRAFT_DATA_MAX_ATTEMPTS = 5
self.DRAFT_DATA_RETRY_SECONDS = 1
KnitClient.CreateController(self.new())

return nil
