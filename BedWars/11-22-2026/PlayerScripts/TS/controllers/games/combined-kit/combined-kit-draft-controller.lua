-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local COMBINED_KIT_SELECTION_LENGTH = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "combined-kit", "combined-kit-constants").COMBINED_KIT_SELECTION_LENGTH
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BackgroundMusicPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "background-music-priority").BackgroundMusicPriority
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "CombinedKitDraftController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.COMBINED_KIT })
    p1.Name = "CombinedKitDraftController"
    p1.draftMaid = Maid.new()
    p1.draftInitialized = false
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 47
    p3:initDraft()
end

self.onKitSelect = RuntimeLib.async(function(p4, p5, p6) -- line: 50
    -- upvalues: RuntimeLib (copy), BedwarsKit (copy), COMBINED_KIT_SELECTION_LENGTH (copy), default (copy)
    if not p4.draftKit then
        p4.draftKit = table.create(COMBINED_KIT_SELECTION_LENGTH, BedwarsKit.RANDOM)
    end

    p4.draftKit[p6 + 1] = p5

    local v4 = RuntimeLib.await(default.Client:Get("CombinedKitDraftSelectKit"):CallServerAsync({
        kit = p5,
        index = p6
    }))

    if v4 then
        p4.draftKit = v4
    end

    return p4.draftKit
end)

function self.initDraft(p7) -- line: 64
    -- upvalues: KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), ClientStore (copy), MatchState (copy), GamePlayerUtil (copy)
    if p7.draftInitialized then
        return nil
    end

    p7.draftInitialized = true
    p7.draftMaid:GiveTask(function() -- line: 69
        -- upvalues: p7 (copy)
        p7.draftInitialized = false
    end)

    if KnitClient2.Controllers.MatchController:getMatchState() == MatchState.PRE then
        p7:mountUI()
    end

    local v5 = ClientStore.changed:connect(function(p8, p9) -- line: 75
        -- upvalues: p7 (copy), MatchState (copy)
        if p8.Game ~= p9.Game and (p8.Game.matchState ~= MatchState.PRE or p8.Game.kitSelectionEnded) then
            p7:unmountUI(true)
        end
    end)

    p7.draftMaid:GiveTask(function() -- line: 82
        -- upvalues: v5 (copy)
        v5:disconnect()
    end)
    p7.draftMaid:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p10) -- line: 85
        -- upvalues: p7 (copy), MatchState (copy)
        if p10.customMatch then
            return nil
        end

        if p10.matchState == MatchState.PRE then
            p7:mountUI()
        else
            p7:unmountUI(true)
        end
    end))
    p7.draftMaid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("Spectator"):Connect(function() -- line: 95
        -- upvalues: p7 (copy), Players (copy), GamePlayerUtil (copy)
        if GamePlayerUtil.getGamePlayer(Players.LocalPlayer):isSpectator() then
            p7:unmountUI()
        end
    end))
end

function self.mountUI(p11) -- line: 101
    -- upvalues: Flamework (copy), RandomUtil (copy), KnitClient (copy), Players (copy), ClientStore (copy), BedwarsAppIds (copy), GamePlayerUtil (copy), BackgroundMusicPriority (copy), GameSound (copy)
    p11:unmountUI()

    if ClientStore:getState().Game.kitSelectionEnded or GamePlayerUtil.getGamePlayer(Players.LocalPlayer):isSpectator() then
        return nil
    end

    local t4 = {
        GameSound.MATCH_MUSIC_FORGE
    }

    KnitClient.Controllers.BackgroundMusicController:startMusic(RandomUtil.randomArraySelectN(t4, 1)[1], BackgroundMusicPriority.MENU)
    p11.draftMaid:GiveTask(function() -- line: 111
        -- upvalues: KnitClient (copy)
        KnitClient.Controllers.BackgroundMusicController:stopMusic(2)
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.COMBINED_KIT_DRAFT_APP, {
        SelectedKits = p11.draftKit
    })
end

function self.unmountUI(p12, p13) -- line: 118
    -- upvalues: Flamework (copy), AudioManager (copy), BedwarsAppIds (copy), GameSound (copy)
    local v6 = p13 ~= nil and p13

    if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.COMBINED_KIT_DRAFT_APP) then
        return
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.COMBINED_KIT_DRAFT_APP)

    if v6 then
        AudioManager:playAudio(GameSound.PVP_ARENA_ROUND_END)
    end

    p12.draftMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
