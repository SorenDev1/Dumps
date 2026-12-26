-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local PvPArenaConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-config").PvPArenaConfig
local PvPArenaGameState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-types").PvPArenaGameState
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PvPArenaIntermissionUI = RuntimeLib.import(script, script.Parent, "ui", "pvp-arena-intermission-ui").PvPArenaIntermissionUI
local PvPArenaRoundUI = RuntimeLib.import(script, script.Parent, "ui", "pvp-arena-round-ui").PvPArenaRoundUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "PvpArenaController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: GameKnitController (copy), GameType (copy), PvPArenaGameState (copy)
    GameKnitController.constructor(p1, { GameType.PVP_ARENA })
    p1.Name = "PvpArenaController"
    p1.gameState = PvPArenaGameState.PRE
end

function self.onGameInit(p2) -- line: 42
    -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), KnitClient2 (copy), TweenService (copy), ClientSyncEvents (copy), ClientStore (copy), PvPArenaConfig (copy), PvPArenaGameState (copy), MatchState (copy), default (copy), GameSound (copy)
    ClientSyncEvents.CanUseLocalAbility:connect(function(p3) -- line: 43
        -- upvalues: p2 (copy), PvPArenaGameState (copy)
        if p2.gameState ~= PvPArenaGameState.IN_PROGRESS then
            p3:setCancelled(true)
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p4) -- line: 48
        -- upvalues: p2 (copy), PvPArenaGameState (copy)
        if p2.gameState ~= PvPArenaGameState.IN_PROGRESS then
            p4:setCancelled(true)
        end
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p5) -- line: 53
        -- upvalues: KnitClient2 (copy), ClientStore (copy), MatchState (copy)
        if p5.matchState ~= MatchState.RUNNING then
            return
        end

        local v3 = KnitClient2.Controllers.TeamController:getTeams()

        local function v4(p6) -- line: 56
            -- upvalues: ClientStore (copy)
            ClientStore:dispatch({
                type = "AddPvPArenaTeamHealth",
                health = 100,
                team = p6
            })
        end

        for v5, v6 in v3 do
            local _ = v5 - 1

            ClientStore:dispatch({
                type = "AddPvPArenaTeamHealth",
                health = 100,
                team = v6
            })
        end
    end)
    default.Client:Get("PvPArenaGameStateChanged"):Connect(function(p7) -- line: 68
        -- upvalues: p2 (copy), BedWarsAudioBuses (copy), AudioManager (copy), TweenService (copy), PvPArenaConfig (copy), PvPArenaGameState (copy), GameSound (copy)
        if p7.gameState == PvPArenaGameState.IN_PROGRESS then
            task.delay(PvPArenaConfig.GRACE_PERIOD_TIME, function() -- line: 70
                -- upvalues: p7 (copy), p2 (copy)
                p2.gameState = p7.gameState
            end)
        else
            p2.gameState = p7.gameState
        end

        if p7.gameState == PvPArenaGameState.INTERMISSION then
            p2:mountIntermissionUI()
            p2:mountRoundUI()

            local v7 = AudioManager:playAudio(GameSound.PVP_ARENA_INTERMISSION_TRACK, {
                bus = BedWarsAudioBuses.MATCH_MUSIC
            }):getAudioPlayer()
            local _task = task
            local roundNumber = p7.roundNumber

            if roundNumber == nil then
                roundNumber = 0
            end

            _task.delay(PvPArenaConfig.getIntermissionRoundTime(PvPArenaConfig.isAugmentRound(roundNumber)), function() -- line: 90
                -- upvalues: v7 (copy), TweenService (copy)
                if not v7 then
                    return
                end

                local v8 = TweenService:Create(v7, TweenInfo.new(3), {
                    Volume = 0
                })

                v8:Play()
                v8.Completed:Once(function() -- line: 96
                    -- upvalues: v7 (copy)
                    v7:Stop()
                end)
            end)
        end

        if p7.gameState == PvPArenaGameState.IN_PROGRESS then
        end

        if p7.gameState == PvPArenaGameState.POST then
            p2:unMountIntermissionUI()
            p2:unMountRoundUI()
        end
    end)
    default.Client:Get("PvPArenaTeamHealthChanged"):Connect(function(p8) -- line: 109
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "SetPvPArenaTeamHealth",
            team = p8.team,
            health = p8.health
        })
    end)
end

function self.getGameState(p9) -- line: 117
    return p9.gameState
end

function self.mountIntermissionUI(_) -- line: 120
    -- upvalues: Flamework (copy), PvPArenaIntermissionUI (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("PvPArenaIntermissionUI") then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "PvPArenaIntermissionUI",
        app = PvPArenaIntermissionUI
    }, {})
end

function self.unMountIntermissionUI(_) -- line: 129
    -- upvalues: Flamework (copy)
    if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("PvPArenaIntermissionUI") then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("PvPArenaIntermissionUI")
end

function self.mountRoundUI(_) -- line: 135
    -- upvalues: Flamework (copy), PvPArenaRoundUI (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("PvPArenaRoundUI") then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "PvPArenaRoundUI",
        app = PvPArenaRoundUI
    }, {})
end

function self.unMountRoundUI(_) -- line: 144
    -- upvalues: Flamework (copy)
    if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("PvPArenaRoundUI") then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("PvPArenaRoundUI")
end

KnitClient.CreateController(self.new())

return nil
