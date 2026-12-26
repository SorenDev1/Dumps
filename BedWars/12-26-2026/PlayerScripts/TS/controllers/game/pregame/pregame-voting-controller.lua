-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "PregameVotingController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PregameVotingController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), MatchState (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("PregameVotingStarted"):Connect(function(p3) -- line: 33
        -- upvalues: p2 (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "BedwarsSetPregameVoteState",
            voteState = p3.snapshot
        })
        ClientStore:dispatch({
            type = "GameSetSome",
            data = {
                pregameVotingEnabled = true
            }
        })
        task.delay(2, function() -- line: 44
            -- upvalues: p3 (copy), p2 (copy)
            p2:tryMount(p3.voteEndTime)
        end)
    end)
    default.Client:Get("PregameVoteSnapshotUpdate"):Connect(function(p4) -- line: 48
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "BedwarsSetPregameVoteState",
            voteState = p4.snapshot
        })
    end)
    default.Client:Get("PregameVoteEnded"):Connect(function(p5) -- line: 54
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "SetPregameVoteWon",
            winningVotingOption = p5.pregameVotingSelection,
            winningVoterIndex = p5.winningVoterIndex
        })
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p6) -- line: 61
        -- upvalues: MatchState (copy)
        if p6.matchState == MatchState.PRE then
        end
    end)
end

function self.voteForPregameOption(_, p8) -- line: 66
    -- upvalues: AudioManager (copy), default (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.UI_CLICK_2)
    default.Client:Get("CastPregameVote"):SendToServer({
        votingOptionIndex = p8
    })
end

function self.tryMount(_, p10) -- line: 72
    -- upvalues: Flamework (copy), ClientStore (copy), BedwarsAppIds (copy), MatchState (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.PREGAME_VOTING) or ClientStore:getState().Game.matchState ~= MatchState.PRE then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.PREGAME_VOTING, {
        VoteStartTime = os.time(),
        VoteEndTime = p10
    })
end

KnitClient.CreateController(self.new())

return nil
