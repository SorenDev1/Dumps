-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local PregameCountdownWrapper = RuntimeLib.import(script, script.Parent, "ui", "pregame-countdown").PregameCountdownWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "PregameController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PregameController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), ClientStore (copy), MatchState (copy), RankUtil (copy)
    ClientStore.changed:connect(function(p3, p4) -- line: 31
        -- upvalues: p2 (copy), MatchState (copy)
        if p3.Game ~= p4.Game then
            if p3.Game.matchState ~= MatchState.PRE then
                p2:unmount()
            elseif p3.Game.customMatch ~= nil and p3.Game.kitSelectionEnded and not p4.Game.kitSelectionEnded then
                p2:mount()
            end
        end
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p5) -- line: 40
        -- upvalues: p2 (copy), KnitClient (copy), ClientStore (copy), MatchState (copy), RankUtil (copy)
        if p5.customMatch then
            if p5.matchState == MatchState.PRE and ClientStore:getState().Game.kitSelectionEnded then
                p2:mount()
            end

            return nil
        end

        if p5.matchState == MatchState.PRE then
            KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p6) -- line: 49
                -- upvalues: p2 (copy), RankUtil (copy)
                if p6 ~= RankUtil.activeRankMeta.queueType then
                    p2:mount()
                end
            end)
        else
            p2:unmount()
        end
    end)

    local Game = ClientStore:getState().Game

    if Game.matchState == MatchState.PRE and Game.customMatch ~= nil and Game.kitSelectionEnded then
        p2:mount()
    end
end

function self.mount(p7) -- line: 64
    -- upvalues: CreateRoduxApp (copy), PregameCountdownWrapper (copy)
    p7:unmount()
    p7.tree = CreateRoduxApp("PregameCountdown", PregameCountdownWrapper)
end

function self.unmount(p8) -- line: 68
    -- upvalues: src (copy)
    if p8.tree then
        src.unmount(p8.tree)
        p8.tree = nil
    end
end

KnitClient.CreateController(self.new())

return nil
